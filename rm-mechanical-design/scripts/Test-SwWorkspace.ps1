#requires -Version 5.1
# Read-only Windows snapshot. Run with -NoProfile. No paths or document names in output.
param([string]$SourceRoot, [string]$WorkRoot)
$ErrorActionPreference = 'Stop'
$stops = [Collections.Generic.List[string]]::new()
$review = [Collections.Generic.List[string]]::new()
$review.Add('verify_session_active_configuration_references_and_unsaved_edits')

# Inspect OS process metadata only. No title, COM, activation or document access.
$instances = @()
try {
    foreach ($proc in (Get-Process -Name SLDWORKS -ErrorAction Stop)) {
        $row = [ordered]@{pid=$proc.Id; startUtc=$null; hasMainWindow=$null; responding=$null}
        try {
            $row.startUtc = $proc.StartTime.ToUniversalTime().ToString('o')
            $handle = $proc.MainWindowHandle
            if ($null -eq $handle) { throw 'window state unavailable' }
            $row.hasMainWindow = ($handle -ne [IntPtr]::Zero)
            # Process.Responding has no useful meaning without a main window.
            if ($row.hasMainWindow) {
                $row.responding = $proc.Responding
                if ($null -eq $row.responding) { throw 'response unavailable' }
                if (!$row.responding) { $stops.Add('unresponsive_process') }
            }
        } catch { $stops.Add('incomplete_process_info') }
        $instances += $row
    }
} catch {
    if ($_.FullyQualifiedErrorId -notlike 'NoProcessFoundForGivenName,*') {
        $stops.Add('process_inventory_failed')
    }
}
if ($instances.Count -gt 1) { $review.Add('match_pid_before_using_COM') }

function Get-SwLocalRoot([string]$Path, [string]$Role) {
    # Reject UNC, mapped drives, provider paths, drive-relative and DOS 8.3 aliases.
    if ([string]::IsNullOrWhiteSpace($Path) -or $Path -match '~\d+([.\\/]|$)') {
        $stops.Add($Role + '_invalid_root')
        return
    }
    if ($Path -notmatch '^[A-Za-z]:[\\/]') {
        if ($Path -match '(^[\\/]|:)' -or $PWD.Provider.Name -ne 'FileSystem') {
            $stops.Add($Role + '_unsupported_path')
            return
        }
        $Path = [IO.Path]::Combine($PWD.ProviderPath, $Path)
    }
    if ($Path -notmatch '^[A-Za-z]:[\\/][^:]*$' -or
        [IO.DriveInfo]::new($Path.Substring(0,1)).DriveType -ne [IO.DriveType]::Fixed) {
        $stops.Add($Role + '_unsupported_drive')
        return
    }
    $root = [IO.DirectoryInfo]::new([IO.Path]::GetFullPath($Path).TrimEnd('\') + '\')
    if (!$root.Parent) { $stops.Add($Role + '_drive_root'); return }
    # Check ancestors from the volume down before touching the next component.
    $chain = [Collections.Generic.Stack[string]]::new()
    for ($p=$root; $p; $p=$p.Parent) { $chain.Push($p.FullName) }
    foreach ($name in $chain) {
        $attr = [IO.File]::GetAttributes($name)
        if ($attr -band [IO.FileAttributes]::ReparsePoint) { $stops.Add($Role + '_linked_root'); return }
        if (!($attr -band [IO.FileAttributes]::Directory)) { $stops.Add($Role + '_not_directory'); return }
    }
    return $root
}

function Measure-SwTree($Root, $Role, $Names) {
    $result = [ordered]@{complete=$false; entries=0; cadFiles=0; locks=0; duplicateFiles=0; links=0}
    $pending = [Collections.Generic.Stack[IO.DirectoryInfo]]::new()
    $pending.Push($Root)
    $timer = [Diagnostics.Stopwatch]::StartNew()
    try {
        while ($pending.Count) {
            $dir = $pending.Pop()
            if ([IO.File]::GetAttributes($dir.FullName) -band [IO.FileAttributes]::ReparsePoint) {
                $result.links++
                continue
            }
            foreach ($entry in $dir.EnumerateFileSystemInfos()) {
                if ($result.entries -ge 10000 -or $timer.Elapsed.TotalSeconds -gt 10) {
                    $stops.Add($Role + '_scan_limit')
                    return $result
                }
                $result.entries++
                if (($entry.Attributes -band [IO.FileAttributes]::ReparsePoint) -or $entry.LinkType) {
                    $result.links++
                } elseif ($entry -is [IO.DirectoryInfo]) {
                    $pending.Push($entry)
                } elseif ($entry.Extension -match '^\.(sldprt|sldasm|slddrw|sldlfp|sldblk)$') {
                    if ($entry.Name.StartsWith('~$')) { $result.locks++; continue }
                    $result.cadFiles++
                    if (!$Names.Add($entry.Name)) { $result.duplicateFiles++ }
                }
            }
        }
        $result.complete = ($result.links -eq 0)
    } catch { $stops.Add($Role + '_scan_failed') }
    if ($result.links) { $stops.Add($Role + '_links_skipped') }
    if ($result.locks) { $stops.Add($Role + '_lock_markers') }
    return $result
}

$source = $work = $shared = $null
if ($args.Count) { $stops.Add('unexpected_arguments') }
elseif ($PSBoundParameters.Count) {
    if ($PSBoundParameters.Count -ne 2) { $stops.Add('both_roots_required') }
    else {
        try {
            $a = Get-SwLocalRoot $SourceRoot 'source'
            $b = Get-SwLocalRoot $WorkRoot 'work'
            if ($a -and $b) {
                $x = $a.FullName.TrimEnd('\') + '\'
                $y = $b.FullName.TrimEnd('\') + '\'
                if ($x.StartsWith($y, [StringComparison]::OrdinalIgnoreCase) -or
                    $y.StartsWith($x, [StringComparison]::OrdinalIgnoreCase)) {
                    $stops.Add('same_or_nested_roots')
                } else {
                    $left = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
                    $right = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
                    $source = Measure-SwTree $a 'source' $left
                    $work = Measure-SwTree $b 'work' $right
                    if ($work.duplicateFiles) { $stops.Add('duplicate_work_cad_names') }
                    $left.IntersectWith($right)
                    $shared = $left.Count
                    if ($shared) { $review.Add('verify_shared_names_by_full_path_in_COM') }
                }
            }
        } catch { $stops.Add('root_or_scan_unavailable') }
    }
}
[ordered]@{
    status = $(if ($stops.Count) { 'stop' } else { 'manual_review' })
    writeAuthorized = $false
    stopReasons = $stops.ToArray()
    review = $review.ToArray()
    processes = $instances
    source = $source
    work = $work
    sharedCadNames = $shared
} | ConvertTo-Json -Depth 5 -Compress
