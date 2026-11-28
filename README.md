# Manage-DnsServer

PowerShell function for my SYST16023 lab (Managing DNS). It creates a DNS host record for every host listed in a text file, then lists the records in the zone.

**Student:** Harmanpreet Kaur (991855668)

## Files

- `Manage-DnsServer.ps1` – the script with the `Manage-DnsServer` function
- `Hosts.txt` – the hosts to add. The first line is the header `HostName,IPAddress`, then one host per line.

## Parameters

| Parameter | Default | Description |
|---|---|---|
| `ZoneName` | `harman.powershell.com` | DNS zone where the records are created |
| `HostFile` | `.\Hosts.txt` | Text file with the hosts |

Both parameters use `ValidateNotNullOrEmpty`, so they cannot be empty.

## Requirements

- Windows Server with the DNS Server role installed
- The forward zone `harman.powershell.com` and a reverse zone for `192.168.1.0/24`
- Run PowerShell as Administrator

## How to run

```powershell
. .\Manage-DnsServer.ps1
Manage-DnsServer
Manage-DnsServer -ZoneName "harman.powershell.com" -HostFile ".\Hosts.txt"
```

Loading the script also runs the function once, because the last line of the script calls it.

## What it does

1. Reads the hosts from the text file with `Import-Csv`.
2. Creates an A record and a PTR record for each host with `Add-DnsServerResourceRecordA -CreatePtr`.
3. Shows a SUCCESS message for each host added.
4. Lists the records in the zone with `Get-DnsServerResourceRecord`.
5. If something fails, such as a missing file or a record that already exists, the `catch` block shows the error message.

## Help

```powershell
Get-Help Manage-DnsServer -Full
```
