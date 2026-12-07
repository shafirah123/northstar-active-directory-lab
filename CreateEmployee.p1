
Import-Module ActiveDirectory

$FirstName = "Alex"
$LastName = "Ross"
$Username = "a.ross"
$Department = "IT"
$Password = Read-Host "Enter temporary password" -AsSecureString

#Find OU
$OU = "OU=$Department, OU=Northstar Employees, DC=northstar,DC=local"

#create employee account
$UserParams = @{
    Name = "$FirstName $LastName"
    GivenName = $FirstName
    SurName = $LastName
    SamAccountName = $Username
    UserPrincipalName = "$Username@northstar.local"
    Path = $OU
    AccountPassword = $Password
    Enabled = $true
    ChangePasswordAtLogon = $true
}

New-ADUser @UserParams

#Add employee to department group
Add-ADGroupMember -Identity "ns_IT" -Members $Username

Write-Host "Employee account created successfully!"
