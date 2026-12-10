# Disk space check script
# Warns if any drive has less than 20% free space
$threshold = 20
Get-PSDrive -PSProvider FileSystem | ForEach-Object {
    $total = $_.Used + $_.Free
    if ($total -gt 0) {
        $freePct = [math]::Round(($_.Free / $total) * 100, 1)
        Write-Output "$($_.Name): $freePct% free"
        if ($freePct -lt $threshold) { Write-Warning "Drive $($_.Name) is low on space!" }
    }
}
