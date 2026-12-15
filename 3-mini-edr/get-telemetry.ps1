$events = Get-WinEvent -FilterHashtable @{
    LogName = 'Microsoft-Windows-Windows Defender/Operational'
    Id = 1116, 1117
} -MaxEvents 10 -ErrorAction SilentlyContinue

if ($events) {
    Write-Host "`nDefender-detektioner och åtgärder:`n"

    $events | Select-Object TimeCreated, Id, Message | Format-List
}
else {
    Write-Host "`nInga Defender-detektioner eller åtgärder hittades."
}