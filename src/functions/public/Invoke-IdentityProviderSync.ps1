function Invoke-IdentityProviderSync {
    <#
    .SYNOPSIS
        Queues an identity sync run (Keycloak and LDAP) that starts within a minute.

    .DESCRIPTION
        Queues an identity sync run (Keycloak and LDAP) that starts within a minute.

    .PARAMETER Mode
        Specifies the mode for the triggered sync.
        Allowed values: "Preview", "Run", "Force"
        Preview: Lists the changes without applying them
        Run:     applies changes
        Force:  applies them without the change limit (offboarding_limit)

    .EXAMPLE
        Invoke-MHIdentityProviderSync

        Queues an identity sync run (Keycloak and LDAP) that starts within a minute

    .INPUTS
        Nothing

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Invoke-IdentityProviderSync.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Position = 0, Mandatory = $false, HelpMessage = "Specifies the mode for the triggered sync.")]
        [ValidateSet("Preview", "Run", "Force")]
        [System.String]
        $Mode = "Preview"
    )

    # Prepare the base Uri path.
    $UriPath = "edit/identity-provider-sync"

    # Prepare the request body.
    $Body = @{
        attr = @{
            mode = $Mode.ToLower()
        }
    }

    if ($PSCmdlet.ShouldProcess("IdP sync.", "Trigger")) {
        Write-MailcowHelperLog -Message "Triggering and IdP sync." -Level Information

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