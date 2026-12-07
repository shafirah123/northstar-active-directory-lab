Northstar Technologies Network Architecture
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------


Lab Environment
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------


| Component | Configuration |
| -------- | -------- |
| Domain  | northstar.local     |
| Main Server   | Northstar-DC01     |
| Main Server IP | 192.168.64.2   |
| Windows Client  | NorthStar-PC01  |
| Windows Client IP| 192.168.64.3    |
| Virtualization  | UTM     |


Network Overview
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

The lab uses a Windows Server 2022 domain controller to manage a Windows 11 client.

```
The domain controller provides:

- Active Directory Domain Services

- DNS

-  user authentication

- Group Policy management

- Department-based file access/sharing
```

Domain Structure
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

##northstar.local

  - Northstar Employees

    - IT

    - HR

    - Finance

    - Marketing

Network Validation
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

```
The following commands were used to validate domain connectivity:

- ipconfig /all

- nslookup northstar.local

- systeminfo
```
The Windows 11 client successfully joined the main server domain
