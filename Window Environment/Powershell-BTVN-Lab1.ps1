#Dat Hostname
Rename-Computer -NewName "srv1" -Force
Restart-Computer

# Dat Ip
New-NetIPAddress -InterfaceAlias Ethernet0 -IPAddress 192.168.0.2 -PrefixLength 24 -DefaultGateway 192.168.0.1 
Set-DnsClientServerAddress -InterfaceAlias Ethernet0 -ServerAddresses 192.168.0.2

#Nang Domain
Install-WindowsFeature -Name AD-Domain-Services -IncludeManagementTools

Install-ADDSForest `
    -DomainName "lab.vn" `
    -InstallDns:$true `
    -Force

#Tao User
$pass = ConvertTo-SecureString "P@ssw0rd123!" -AsPlainText -Force

New-ADUser `
  -Name "sv1" `
  -GivenName "sv1" `
  -SamAccountName "sv1" `
  -UserPrincipalName "sv1@lab.vn" `
  -AccountPassword $pass `
  -Enabled:$true `
  -ChangePasswordAtLogon:$false