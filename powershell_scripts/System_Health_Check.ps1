# Get system CPU and memory usage
$CPU = (Get-Counter '\Processor(_Total)\% Processor Time').CounterSamples.CookedValue
$RAM = (Get-Counter '\Memory\Available MBytes').CounterSamples.CookedValue

Write-Host "CPU Usage:" ([math]::Round($CPU,2)) "%"
Write-Host "Available Memory:" ([math]::Round($RAM,0)) "MB"

# Optional alert for high CPU
if ($CPU -gt 85) {
    Write-Host "⚠️ High CPU usage detected!" -ForegroundColor Red
}
