function Import-DkimKey {
    <#
    .SYNOPSIS
        Imports an RSA private key as the DKIM key of a domain.

    .DESCRIPTION
        Imports an RSA private key as the DKIM key of a domain.

    .PARAMETER Identity
        The name of the domain for which to import a DKIM key.

    .PARAMETER FilePath
        The path to a file containing the private key in PEM format.

    .PARAMETER PrivateKeyString
        The private key string in PEM format.

    .PARAMETER DkimSelector
        The DKIM selector string for which to set the key.

    .PARAMETER Overwrite
        Overwrite any existing DKIM key.

    .EXAMPLE
        Import-MHDkimKey

    .INPUTS
        Nothing

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Import-DkimKey.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding(SupportsShouldProcess = $true, DefaultParameterSetName = "FilePath")]
    param(
        [Parameter(Position = 0, Mandatory = $false, HelpMessage = "The name of the domain for which to import a DKIM key.")]
        [MailcowHelperArgumentCompleter("Domain")]
        [Alias("Domain")]
        [System.String[]]
        $Identity,

        [Parameter(ParameterSetName = "FilePath", Position = 1, Mandatory = $true, HelpMessage = "The path to a file containing the private key in PEM format.")]
        [System.IO.FileInfo]
        $FilePath,

        [Parameter(ParameterSetName = "PrivateKeyString", Position = 1, Mandatory = $true, HelpMessage = "The private key string in PEM format.")]
        [System.String]
        $PrivateKeyString,

        [Parameter(Position = 2, Mandatory = $true, Helpmessage = "The DKIM selector string for which to set the key.")]
        [ValidatePattern("[a-zA-Z0-9-_\.]")]
        [System.String]
        $DkimSelector = "dkim",

        [Parameter(Position = 3, Mandatory = $false, HelpMessage = "Overwrite any existing DKIM key.")]
        [System.Management.Automation.SwitchParameter]
        $Overwrite
    )

    # Prepare the base Uri path.
    $UriPath = "add/dkim_import"

    if ($PSCmdlet.ParameterSetName -eq "FilePath") {
        $PrivateKeyString = Get-Content -Path $FilePath
    }

    # Prepare the request body.
    $Body = @{
        domain           = $Identity
        dkim_selector    = $DkimSelector
        private_key_file = $PrivateKeyString
        overwrite        = [System.Byte]$Overwrite.IsPresent
    }

    if ($PSCmdlet.ShouldProcess("RSA private key [$($RedirectUriItem.AbsoluteUri)].", "Import")) {
        Write-MailcowHelperLog -Message "Importing RSA private key for domain [$Identity]." -Level Information

        # Execute the API call.
        $InvokeMailcowApiRequestParams = @{
            UriPath = $UriPath
            Method  = "POST"
            Body    = $Body
        }
        $Result = Invoke-MailcowApiRequest @InvokeMailcowApiRequestParams

        # Return the result.
        $Result
    }
}