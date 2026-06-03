# Azure User Automation Lab

## Overview

This project demonstrates how to automate user provisioning and group assignment in Microsoft Entra ID using PowerShell and Microsoft Graph.

The lab simulates a real-world identity and access management (IAM) environment where users are created from a CSV file and automatically assigned to security groups based on department.

## Technologies Used

* Microsoft Azure
* Microsoft Entra ID
* Microsoft Graph PowerShell SDK
* PowerShell 7
* Git
* GitHub
* Visual Studio Code

## Features

* Create users from a CSV file
* Create security groups
* Automatically assign users to groups
* Prevent duplicate user creation
* Verify group membership
* Manage identities using Microsoft Graph

## Project Structure

Azure-User-Automation-Lab/

* users.csv
* create-users.ps1
* assign-groups.ps1
* README.md

## Security Groups Created

* IT Support
* Security Team
* HR Department

## Sample Users Created

* John Doe
* Jane Smith
* Mike Brown
* Sarah Jones
* David Lee
* Emily Davis

## How to Run

Connect to Microsoft Graph:

Connect-MgGraph -TenantId "<TenantID>" -Scopes "User.ReadWrite.All","Group.ReadWrite.All","Directory.ReadWrite.All" -UseDeviceCode

Create users:

./create-users.ps1

Assign users to groups:

./assign-groups.ps1

## Skills Demonstrated

* Identity and Access Management (IAM)
* Microsoft Entra ID Administration
* User Provisioning
* Group Management
* PowerShell Automation
* Microsoft Graph API
* Git Version Control
* Cloud Administration

## Results

Successfully automated user creation and department-based group assignment using Microsoft Entra ID and PowerShell.

## Author

Christopher Frimpong
Security+ Certified | U.S. Army Transitioning Service Member | Cloud & Infrastructure Enthusiast
