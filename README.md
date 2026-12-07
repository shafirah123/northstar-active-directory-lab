Northstar Tech | Active Directory & Windows Server Lab

Project Overview
----------------------------------------------------------------------------------------------------------------------------------------------
This project simulates administration of a small enterprise IT environment for a fictional company, Northstar Tech.

The objective was to build a centralized Windows domain environment that allows IT administrators to manage employee accounts, enforce security policies, control departmental file access, and automate administrative tasks.

The lab was built with Windows Server 2022 and Windows 11 virtual machines running in UTM on an Apple Silicon Mac.m

Business Scenario
----------------------------------------------------------------------------------------------------------------------------------------------

Northstar Tech has approximately 50 employees across four departments:

Department

Employees
___________

| Department | Employees | 
| -------- | -------- | 
| HR       | 10       | 
| IT       | 10       | 
| Finance  | 15       | 
| Marketing | 15       | 
| Total     | 50       | 


The company needed a  system to manage employee authentication, department resources, and overall security.

I have designed and implemented an Active Directory environment to address these requirements.

Technologies & Tools
----------------------------------------------------------------------------------------------------------------------------------------------
- Windows Server 2022
- Windows 11
- Active Directory Domain Services
- DNS Server
- Group Policy Management (GPO)
- Active Directory Users and Computers
- PowerShell
- UTM Virtualization
- Windows File Sharing

Lab Architecture
----------------------------------------------------------------------------------------------------------------------------------------------
| Component | Configuration | 
| -------- | -------- | 
| Main Server   | Northstar-DC01     | 
| Client Computer   | NorthStar-PC01     | 
| Domain Name   | northstar.local     | 
| Server IP  | 192.168.64.2     | 
| OS Main   | Windows Server 2022     | 
| OS Client   | Windows 11     | 
 

Active Directory Structure
----------------------------------------------------------------------------------------------------------------------------------------------

The domain was organized using Organizational Units (OUs) to separate employees by department.

northstar.local
  -  Northstar Employees: IT - HR - Finance - Marketing

Department security groups were created to manage access:

 - ns_IT

 - ns_HR

 - ns_Finance

 - ns_Marketing

Project Implementation
----------------------------------------------------------------------------------------------------------------------------------------------


1. Windows Server Configuration

  - Installed Windows Server 2022.

  - Renamed server to Northstar-DC01.

  - Configured Active Directory Domain Services.

  - Created the northstar.local domain.

2. Active Directory Management

  - Created organizational units for four departments.

  - Created department security groups.

  - Created employee accounts.

3. Group Policy

  - Configured domain password policies.

  - Applied Group Policy to the Windows client.

  - Validated policy application.

4. File Sharing and Permissions

  - Created department-specific shared folders.

  - Configured NTFS permissions.

  - Configured network share permissions.

  - Tested authorized and restricted access.

5. PowerShell Automation

  - Created a PowerShell script to automate employee account creation.

  - Automated account placement in the appropriate OU.

  - Added employees to department security groups.


Testing & Validation
----------------------------------------------------------------------------------------------------------------------------------------------

The following tests were performed:

| Test | Results |
| -------- | -------- |
| AD Domain Created    | Successful     |
| DNS domain resolution    | Successful     |
| Windows 11 domain joining | Successful     |
| Employee domain authoentication  | Successful     |
| Group Policy   | Successful     |
| Departmental file sharing   | Successful     |
| Department access restrictions   | Successful     |
| Powershell employee creation    | Successful     |

Skills Demonstrated
----------------------------------------------------------------------------------------------------------------------------------------------

- Windows Server Administration

- Active Directory Management

- DNS Configuration and Troubleshooting

- User and Group Administration

- Group Policy Management

- Network Troubleshooting

- File Sharing and NTFS Permissions

- PowerShell Automation

- Virtual Machine Administration

- IT Documentation and Troubleshooting


Project Screenshots:
----------------------------------------------------------------------------------------------------------------------------------------------

## Project Screenshots

### Active Directory
![Active Directory Structure](screenshots/active-directory/active-directory-ous.png)

### Group Policy
![Group Policy Configuration](screenshots/group-policy/group-policy.png)

### File Sharing and Permissions
![Department Shared Folders](screenshots/permissions/shared-folders.png)

![Access Restrictions](screenshots/permissions/access-restrictions.png)

### PowerShell Automation
![Employee Account Automation](screenshots/powershell/powershell-automation.png)

Security Notes
----------------------------------------------------------------------------------------------------------------------------------------------

This project was developed in an isolated virtual lab environment using fictional employee information and a test domain.

Passwords and credentials should not be stored in publicly accessible scripts or documentation.

Project Status
----------------------------------------------------------------------------------------------------------------------------------------------

Completed: Core Active Directory, DNS, Group Policy, departmental permissions, domain authentication, and employee account automation.

Future Improvements:
----------------------------------------------------------------------------------------------------------------------------------------------

Automate bulk employee creation from a CSV file.

Create PowerShell scripts for employee offboarding.

Generate Active Directory user reports.

Expand Group Policy testing.

Document backup and recovery procedures.
