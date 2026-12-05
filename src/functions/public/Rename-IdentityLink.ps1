function Rename-IdentityLink {
    <#
    .SYNOPSIS
        Removes the link of a mailbox to its Identity Provider user.

    .DESCRIPTION
        Removes the link of a mailbox to its Identity Provider user.

    .PARAMETER Identity
        The mail address of the mailbox for which to remove the IdP link.

    .EXAMPLE
        Rename-MHIdentityLink -Identity "user1@example.com"

        Removes the IdP link for user1@exmample.com.

    .INPUTS
        System.Net.Mail.MailAddress[]

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Rename-IdentityLink.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = "High")]
    param(
        [Parameter(Position = 0, Mandatory = $true, ValueFromPipeline = $true, HelpMessage = "The mail address of the mailbox for which to remove the IdP link.")]
        [MailcowHelperArgumentCompleter("Mailbox")]
        [Alias("Mailbox")]
        [System.Net.Mail.MailAddress[]]
        $Identity
    )

    begin {
        # Prepare the base Uri path.
        $UriPath = "delete/identity-link"
    }

    process {
        # Prepare the RequestUri path.
        $RequestUriPath = $UriPath

        # Prepare the request body.
        $Body = foreach ($IdentityItem in $Identity) {
            $IdentityItem.Address
            Write-MailcowHelperLog -Message "Adding address [$($IdentityItem.Address)] to job queue."
        }

        if ($PSCmdlet.ShouldProcess("identity-link for [$($Identity.Count)] mailbox user.", "Delete")) {
            Write-MailcowHelperLog -Message "Delete identity-link for [$($Identity.Count)] mailbox user." -Level Information

            # Execute the API call.
            $InvokeMailcowApiRequestParams = @{
                UriPath = $RequestUriPath
                Method  = "POST"
                Body    = $Body
            }
            $Result = Invoke-MailcowApiRequest @InvokeMailcowApiRequestParams

            # Return the result.
            $Result
        }
    }
}
