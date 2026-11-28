#Parameters
# No script-level parameters are required.

#Functions
function Manage-DnsServer {

<#
.SYNOPSIS
    Manages a DNS Server by creating a host record for every host in a text file.

.DESCRIPTION
    Reads a text file with a header line (HostName,IPAddress) and creates
    an A record (with a PTR record) in the DNS zone for each host.
    Then it lists the records in the zone. Errors are handled with try/catch.

.PARAMETER ZoneName
    DNS zone name. Default: harman.powershell.com

.PARAMETER HostFile
    Text file with the hosts (header: HostName,IPAddress). Default: .\Hosts.txt

.EXAMPLE
    Manage-DnsServer

.EXAMPLE
    Manage-DnsServer -ZoneName "harman.powershell.com" -HostFile ".\Hosts.txt"

.NOTES
    Author: Harmanpreet Kaur
    Created: 2026-11-24
#>

    [CmdletBinding()]
    param(
        [ValidateNotNullOrEmpty()]
        [string]$ZoneName = "harman.powershell.com",

        [ValidateNotNullOrEmpty()]
        [string]$HostFile = ".\Hosts.txt"
    )

    try {
        $Hosts = Import-Csv -Path $HostFile -ErrorAction Stop

        foreach ($Item in $Hosts) {
            Add-DnsServerResourceRecordA -ZoneName $ZoneName -Name $Item.HostName -IPv4Address $Item.IPAddress -CreatePtr -ErrorAction Stop
            Write-Host "SUCCESS: $($Item.HostName) added."
        }

        Get-DnsServerResourceRecord -ZoneName $ZoneName -ErrorAction Stop
    }
    catch {
        Write-Host "ERROR: $($PSItem.Exception.Message)"
    }
}

#Execution Code
Manage-DnsServer
