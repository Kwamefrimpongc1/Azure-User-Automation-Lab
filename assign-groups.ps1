$users = Import-Csv ./users.csv

$groups = @{
    "IT" = "3567a1d2-143e-4c10-b392-c9138f31b81b"
    "Security" = "6888168f-e02b-4936-afc4-74caff3e6e6f"
    "HR" = "3d090885-bd21-4cc5-9c42-0dc71ad23c19"
}

$domain = "Christopherfrimpong1outlook.onmicrosoft.com"

foreach ($user in $users) {
    $upn = "$($user.Username)@$domain"
    $createdUser = Get-MgUser -UserId $upn
    $groupId = $groups[$user.Department]

    Write-Host "Adding $($user.DisplayName) to $($user.Department) group"

    New-MgGroupMember `
        -GroupId $groupId `
        -DirectoryObjectId $createdUser.Id
}