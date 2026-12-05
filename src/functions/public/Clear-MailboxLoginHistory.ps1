function Clear-MailboxLoginHistory {
    <#
    .SYNOPSIS
        Deletes the login history of a mailbox.

    .DESCRIPTION
        Deletes the login history of a mailbox.

    .PARAMETER Identity
        The mail address for to delete the login history.

    .EXAMPLE
        Clear-MHMailboxLoginHistory -Identity "user1@example.com"

        Deletes the SOGo data of the mailbox of user "user1".

    .INPUTS
        System.Net.Mail.MailAddress

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Clear-MailboxLoginHistory.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = "High")]
    param(
        [Parameter(ParameterSetName = "Identity", Position = 0, Mandatory = $false, ValueFromPipeline = $true, HelpMessage = "The mail address of the mailbox for which to delete the SOGo profile.")]
        [MailcowHelperArgumentCompleter("Mailbox")]
        [Alias("Mailbox")]
        [System.Net.Mail.MailAddress[]]
        $Identity
    )

    begin {
        # Prepare the base Uri path.
        $UriPath = "get/reset-last-login/"
    }

    process {
        foreach ($IdentityItem in $Identity) {
            if ($PSCmdlet.ShouldProcess($IdentityItem.Address, "Delete login history")) {
                Write-MailcowHelperLog -Message "Deleting the login history for the mailcow mailbox." -Level Information

                # Prepare the RequestUri path.
                $RequestUriPath = $UriPath + [System.Web.HttpUtility]::UrlEncode($IdentityItem.Address)

                # Execute the API call.
                $Result = Invoke-MailcowApiRequest -UriPath $RequestUriPath

                # Return result.
                $Result
            }
        }
    }
}
