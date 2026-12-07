Implementation Notes
----------------------------------------------------------------------------------------------------------------------------------
Project Implementation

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

    - Verified account creation.
