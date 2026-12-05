function Remove-IdentityProviderConfig {
    <#
    .SYNOPSIS
        Deletes all Identity Provider settings, mailbox links and the sync history. Refused while any mailbox uses an external provider.

    .DESCRIPTION
        Deletes all Identity Provider settings, mailbox links and the sync history. Refused while any mailbox uses an external provider.

    .EXAMPLE
        Remove-MHIdentityProviderConfig

        Deletes all Identity Provider settings, mailbox links and the sync history. Refused while any mailbox uses an external provider.

    .INPUTS
        Nothing

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Remove-IdentityProviderConfig.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = "High")]
    param()

    # Prepare the base Uri path.
    $UriPath = "delete/identity-provider"

    # Prepare the request body. In this case just an empty JSON array.
    $Body = ConvertTo-Json @()

    if ($PSCmdlet.ShouldProcess("identity-provider configuration.", "Delete")) {
        Write-MailcowHelperLog -Message "Deleting identity-provider configuration." -Level Warning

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
