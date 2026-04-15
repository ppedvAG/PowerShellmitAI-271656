<#
.SYNOPSIS
 Kurzbeschreibung
.DESCRIPTION
 Lange Beschreibung was das Skript so macht
.PARAMETER EventId
 Dieser Parameter definiert ob Anmelde, Abmelde oder fehlgeschlagene Anmeldungen ausgegegeben werden
.EXAMPLE
 Beispiel wie das Skript verwendet wird
 Skriptname.ps1 -EventId 4624

 Ausgabe der Anmeldeevents
.LINK
 https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_comment_based_help?view=powershell-7.6
#>
[cmdletBinding()]
param(
[Parameter(Mandatory=$true)]
[ValidateSet(4624,4625,4634)]
[int]$EventId,

[int]$Count = 5
)

Write-Verbose -Message "Optionale Ausgaben / Ausführliche Hinweise auszugeben "
Get-WinEvent -LogName Security | Where-Object -FilterScript {$PSItem.Id -eq $EventId} | Select-Object -First $Count

