# Connect to Microsoft 365
Connect-MsolService

# Retrieve all licensed users
$users = Get-MsolUser -All | Where-Object { $_.isLicensed -eq $true }

# Export to CSV
$users | Select DisplayName, UserPrincipalName, @{Name="Licenses";Expression={($_.Licenses.AccountSkuId -join ",")}} |
Export-Csv "../results/M365_Licensed_Users.csv" -NoTypeInformation

Write-Host "✅ Microsoft 365 License Report generated successfully."
