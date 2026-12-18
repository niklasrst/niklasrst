#iex (irm aka.rastlabs.com/setup)

Install-PackageProvider -Name NuGet -Force -Confirm:$false
Install-Module -Name Microsoft.WinGet.Client -Force -Confirm:$false
Repair-WinGetPackageManager -AllUsers -Force
winget install git.git --source winget --force

$dotfiles = "C:\Data\repos\dotfiles"
Start-Process "C:\Program Files\Git\cmd\git.exe" -ArgumentList "clone https://github.com/niklasrst/dotfiles.git $($dotfiles)" -Wait -PassThru
Start-Sleep -Seconds 2
Start-Process -FilePath "powershell.exe" -ArgumentList "-File `"$dotfiles\configure-windows.ps1`"" -Wait
