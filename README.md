Northstar Tech | Active Directory & Windows Server Lab

Project Overview
----------------------------------------------------------------------------------------------------------------------------------------------
This project simulates the administration of a small enterprise IT environment for a fictional company, Northstar Tech.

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
| Domain Name   | north.local     | 
| Server IP  | 192.168.64.2     | 
| OS Main   | Window Server 2022     | 
| OS Client   | Windows 11     | 
 

Active Directory Structure
----------------------------------------------------------------------------------------------------------------------------------------------

The domain was organized using Organizational Units (OUs) to separate employees by department.

northstar.local
│
└── Northstar Employees
    ├── IT
    ├── HR
    ├── Finance
    └── Marketing

Department security groups were created to manage access:

- ns_IT

- ns_HR

- ns_Finance

- ns_Marketing

Project Implementation
----------------------------------------------------------------------------------------------------------------------------------------------


1. Windows Server & Domain Controller

- Installed Windows Server 2022.

- Configured the server name as Northstar-DC01.

- Installed Active Directory Domain Services.

- Promoted the server to a domain server.

- Created the northstar.local domain.

- Configured DNS for domain name resolution.

2. Active Directory User Management
----------------------------------------------------------------------------------------------------------------------------------------------

- Created Organizational Units.

- Created employee accounts.

- Organized accounts by department.

- Created department-based security groups.

- Verified employee authentication using a domain-joined Windows 11 client.

3. Group Policy Management
----------------------------------------------------------------------------------------------------------------------------------------------

- Created and configured Group Policy Objects.

- Configured password and account security settings.

- Applied Group Policy to the employee environment.

- Used gpupdate /force to refresh policies.

- Used gpresult /r to verify applied policies.

4. Departmental File Sharing & Permissions
----------------------------------------------------------------------------------------------------------------------------------------------

Created a centralized company directory:

C:\CompanyData
│
├── IT
├── HR
├── Finance
└── Marketing

Configured departmental security groups with Modify permissions on the folders.

Administrators have Full Control.

Created a network share that employees could access from domain-joined computers.

Tested departmental access to verify that employees could access their authorized resources while being restricted from other departments' folders.

5. PowerShell Automation
----------------------------------------------------------------------------------------------------------------------------------------------

Created a PowerShell script to automate Active Directory employee account creation.

The script:

- Creating employee accounts.

- Assigning usernames and passwords.

- Placing employees in the appropriate OU.

- Adding employees to departmental security groups.

- Example employee created through automation: ....

Testing & Validation
----------------------------------------------------------------------------------------------------------------------------------------------

The following tests were performed:

| Test | Results |
| -------- | -------- |
| AD Domain Created    | Sucessful     |
| DNS domain resolution    | Sucessful     |
| Windows 11 domain joining | Successful     |
| Employee domain authoentication  | Sucessful     |
| Group Policy   | Sucessful     |
| Departmental file sharing   | Sucessful     |
| Department access restrictions   | Sucessful     |
| Powershell employee creation    | Sucessful     |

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

Project Screenshots

Screenshots will be added here to demonstrate the completed lab configuration and testing.

Planned screenshots:
----------------------------------------------------------------------------------------------------------------------------------------------

Windows Server and Domain Controller.

Active Directory Organizational Units.

Department Security Groups.

Group Policy Management.

Domain-joined Windows 11 client.

Departmental folder permissions.

Successful employee authentication.

PowerShell automation script and results.

Security Notes
----------------------------------------------------------------------------------------------------------------------------------------------

This is a simulated lab environment using fictional employees and a private test domain.

No production credentials, real employee information, or sensitive infrastructure details should be published.

Any scripts uploaded to this repository should be reviewed to remove hardcoded passwords before publication.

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
