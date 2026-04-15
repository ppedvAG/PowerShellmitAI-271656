<#
.SYNOPSIS
 Kurzbeschreibung
.DESCRIPTION
 Lange Beschreibung was das Skript so macht
.PARAMETER EventId
 Dieser Parameter definiert ob Anmelde, Abmelde oder fehlgeschlagene Anmeldungen ausgegegeben werden
.EXAMPLE
 Beispiel wie das Skript verwendet wird
.LINK
 https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_comment_based_help?view=powershell-7.6
#>
[cmdletBinding()]
param(
[Parameter(ValueFromPipeline = $true, ValueFromPipelineByPropertyName=$true)]
[string]$Name,

[Parameter(ValueFromPipelineByPropertyName=$true)]
[string]$DisplayName
)
Begin
{
    Write-Verbose -Message "Der Begin Block wird einmal zum Start ausgeführt"
    # Den Begin Block verwendet man z.B. zum initialisieren von Variablen, Remote Connections oder einfach nur zum importieren von Modulen
}
Process
{# Der Prozess Block wird für jedes übergebene Objekt aus der Pipeline ausgeführt
    Write-Host -Object "$Name ($DisplayName)"
}
End
{
    Write-Verbose -Message "Der Begin Block wird einmal zum Ende ausgeführt"
    # Den End Block verwendet man z.B. zum leeren von Variablen oder Schließen von Remote Conenctions oder zum entladen von Modulen
}