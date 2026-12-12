$servers = Get-ExchangeServer | select-object Name

$ServerStatus = @{}

foreach ($server in $servers)
{
    $Status = Test-ServiceHealth -Server $server.Name | Where-Object RequiredServicesRunning -eq $False
    if (-Not $Status)
    {
        Continue
    }
    $ServicesNotRunning = $Status.Servicesnotrunning -join ","
    $ServerStatus.Add($server.Name,$ServicesNotRunning)
}

Write-Host -ForegroundColor Green -Object "`nThe following required services are not running on corresponding servers:"
$ServerStatus