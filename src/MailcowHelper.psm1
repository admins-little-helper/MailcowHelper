# Adding Module variable, aka Pseudo-Namespace
# More information can be found here: https://thedavecarroll.com/powershell/how-i-implement-module-variables/
$MailcowHelper = [ordered]@{
    ConnectParams           = @{}
    ArgumentCompleterConfig = @{
        EnableFor = @(
            "Alias",
            "AliasDomain",
            "Domain",
            "DomainTemplate",
            "DomainAdmin",
            "Mailbox",
            "MailboxTemplate",
            "Resource"
        )
    }
    ArgumentCompleter       = @{}
    FormatColors            = @{
        RedWhite = "`e[41m{0}`e[0m" # Red background, white foreground
        DarkRed  = "`e[91m{0}`e[0m"
        Red      = "`e[31m{0}`e[0m"
        Yellow   = "`e[33m{0}`e[0m"
        Blue     = "`e[34m{0}`e[0m"
        Cyan     = "`e[36m{0}`e[0m"
        Green    = "`e[32m{0}`e[0m"
        Magenta  = "`e[35m{0}`e[0m"
    }
}
New-Variable -Name MailcowHelperSession -Value $MailcowHelper -Scope Script -Force

# Get public and private function definition files.
$PublicScripts = @( Get-ChildItem -Path $PSScriptRoot\functions\public\*.ps1 -ErrorAction SilentlyContinue )
$PrivateScripts = @( Get-ChildItem -Path $PSScriptRoot\functions\private\*.ps1 -ErrorAction SilentlyContinue )

# Dot source the files
foreach ($ScriptToImport in @($PublicScripts + $PrivateScripts)) {
    try {
        Write-Verbose -Message "Importing script [$($ScriptToImport.FullName)]."
        . $ScriptToImport.FullName
    }
    catch {
        Write-Error -Message "Failed to import function [$($ScriptToImport.FullName)]: $_"
    }
}

Export-ModuleMember -Function $PublicScripts.Basename -Alias *
