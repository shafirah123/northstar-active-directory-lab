

# Import Active Directory
try {
    Import-Module ActiveDirectory -ErrorAction Stop
}
catch {
    Write-Error "Could not load Active Directory module: $($_.Exception.Message)"
    exit 1
}

$FirstName = "Alex"
$LastName = "Ross"
$Username = "a.ross"
$Department = "IT"
$Password = Read-Host "Enter temporary password" -AsSecureString

#Find OU
$OU = "OU=$Department,OU=Northstar Employees,DC=northstar,DC=local"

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

try { 
New-ADUser @UserParams -ErrorAction Stop

#Add employee to department group
Add-ADGroupMember -Identity "ns_IT" -Members $Username -ErrorAction Stop

Write-Host "Employee account created successfully!" 
}

catch { 
    Write-Host "An error occurred during employee creation or group assignment."
    Write-Host "Error details: $($_.Exception.Message)"
    exit 1
}
