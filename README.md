# Azure User Automation Lab

## Overview
This project demonstrates how to automate user creation and group assignment in Microsoft Entra ID using PowerShell and Microsoft Graph.

## Tools Used
- Microsoft Azure
- Microsoft Entra ID
- PowerShell 7
- Microsoft Graph PowerShell SDK
- VS Code
- GitHub

## What This Lab Does
- Connects to Microsoft Graph
- Creates security groups in Microsoft Entra ID
- Creates users from a CSV file
- Assigns users to groups based on department
- Verifies group membership

## Groups Created
- IT Support
- Security Team
- HR Department

## Files
- `users.csv` - List of users and departments
- `create-users.ps1` - Creates users from the CSV file
- `assign-groups.ps1` - Assigns users to groups
- `README.md` - Project documentation

## Skills Demonstrated
- Identity and Access Management
- User provisioning
- Group management
- PowerShell scripting
- Microsoft Graph automation
- Cloud administration basics

## Commands Used

```powershell
Connect-MgGraph -TenantId "a1b0866b-6ee3-4316-a194-23fc2c666afa" -Scopes "User.ReadWrite.All","Group.ReadWrite.All","Directory.ReadWrite.All" -UseDeviceCode