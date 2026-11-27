# Creates AD users from a CSV and adds them to their department group.
param(
    [string]$CsvPath = ".\new-users.csv",
    [string]$Domain  = "lab.local",
    [string]$BaseDN  = "DC=lab,DC=local"
)

$password = ConvertTo-SecureString "Welcome123!" -AsPlainText -Force

Import-Csv $CsvPath | ForEach-Object {
    $sam = ($_.FirstName.Substring(0,1) + $_.LastName).ToLower()

    if (Get-ADUser -Filter "SamAccountName -eq '$sam'" -ErrorAction SilentlyContinue) {
        Write-Host "Skipping $sam - already exists" -ForegroundColor Yellow
        return
    }

    New-ADUser -Name "$($_.FirstName) $($_.LastName)" `
        -GivenName $_.FirstName -Surname $_.LastName `
        -SamAccountName $sam -UserPrincipalName "$sam@$Domain" `
        -Path "OU=$($_.Department),$BaseDN" `
        -AccountPassword $password -Enabled $true `
        -ChangePasswordAtLogon $true

    Add-ADGroupMember -Identity "GG_$($_.Department)" -Members $sam
    Write-Host "Created $sam in $($_.Department)" -ForegroundColor Green
}