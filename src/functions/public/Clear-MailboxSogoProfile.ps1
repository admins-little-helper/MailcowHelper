function Clear-MailboxSogoProfile {
    <#
    .SYNOPSIS
        Deletes the SOGo data of a mailbox (profile, settings, calendars and address books).

    .DESCRIPTION
        Deletes the SOGo data of a mailbox (profile, settings, calendars and address books).

    .PARAMETER Identity
        The mail address for to delete the SOGo profile and data.

    .EXAMPLE
        Clear-MHMailboxSogoProfile -Identity "user1@example.com"

        Deletes the SOGo data of the mailbox of user "user1".

    .EXAMPLE
        (Get-MHMailbox | Where-Object {$_.LastSogoLogin -lt ((Get-Date).AddDays(-90))}).Username | Clear-MHMailboxSogoProfile

        Deletes the SOGo data of all mailboxes that have not logged in to SOGo for at least 90 days.

    .INPUTS
        System.Net.Mail.MailAddress

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Clear-MailboxSogoProfile.md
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
        $UriPath = "delete/sogo_profile"
    }

    process {
        # Prepare the request body. Set it to the mail address of all specified addresses.
        $Body = foreach ($IdentityItem in $Identity) {
            $IdentityItem.Address
        }

        if ($PSCmdlet.ShouldProcess($Body, "Delete SOGo profile")) {
            Write-MailcowHelperLog -Message "Deleting the SOGo profile for the specified mailcow mailboxes." -Level Information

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
}
