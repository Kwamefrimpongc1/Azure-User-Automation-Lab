$domain = "Christopherfrimpong1outlook.onmicrosoft.com"

$users = Import-Csv ./users.csv

foreach ($user in $users) {

    $passwordProfile = @{
        Password = "TempPass123!"
        ForceChangePasswordNextSignIn = $true
    }

    $upn = "$($user.Username)@$domain"

    $existingUser = Get-MgUser -UserId $upn -ErrorAction SilentlyContinue

    if ($existingUser) {
        Write-Host "User already exists: $($user.DisplayName). Skipping..."
    }
    else {
        Write-Host "Creating user: $($user.DisplayName)"

        New-MgUser `
            -DisplayName $user.DisplayName `
            -UserPrincipalName $upn `
            -MailNickname $user.Username `
            -AccountEnabled `
            -PasswordProfile $passwordProfile
    }
}