function New-MailboxAntiSpamPolicy {
    <#
    .SYNOPSIS
        Add a blacklist or whitelist policy for a mailbox.

    .DESCRIPTION
        Add a blacklist or whitelist policy for a mailbox.

    .PARAMETER Identity
        The mail address of the mailbox for which to add a policy

    .PARAMETER From
        The from email address, domain or pattern

    .PARAMETER ListType
        Add the specified from address either to the whitelist or blacklist.

    .EXAMPLE
        New-MHMailboxAntiSpamPolicy -Identity "user1@example.com" -From "spamexample.com" -ListType Blacklist

        Adds a blacklist entry for mailbox "user1@example.com" for mails coming from "spamexample.com".

    .INPUTS
        System.String[]

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/New-MailboxAntiSpamPolicy.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(ParameterSetName = "Identity", Position = 0, Mandatory = $true, ValueFromPipeline = $true, HelpMessage = "The mail address of the mailbox for which to add a policy.")]
        [MailcowHelperArgumentCompleter("Mailbox")]
        [Alias("Mailbox")]
        [System.Net.Mail.MailAddress[]]
        $Identity,

        [Parameter(Position = 1, Mandatory = $true, HelpMessage = "The from email address, domain or pattern.")]
        [System.String]
        $From,

        [Parameter(Position = 2, Mandatory = $true, HelpMessage = "Add the specified from address either to the whitelist or blacklist.")]
        [ValidateSet("Whitelist", "Blacklist")]
        [System.String]
        $ListType
    )

    begin {
        # Prepare the base Uri path.
        $UriPath = "add/mailbox-policy/"
    }

    process {
        foreach ($IdentityItem in $Identity) {
            # Prepare the RequestUri path.
            $RequestUriPath = $UriPath

            $Body = @{
                domain      = $IdentityItem.Address
                object_from = $From
                object_list = switch ($ListType) {
                    "Whitelist" {
                        Write-MailcowHelperLog -Message "[$IdentityItem.Address] Adding address record to whitelist."
                        "wl"
                        break
                    }
                    "Blacklist" {
                        Write-MailcowHelperLog -Message "[$IdentityItem.Address] Adding address record to blacklist."
                        "bl"
                        break
                    }
                    default {
                        # Should never reach this point.
                        Write-MailcowHelperLog -Message "Unknown value for parameter "List"." -Level Error
                    }
                }
            }

            if ($PSCmdlet.ShouldProcess("anti-spam policy for mailbox [$($IdentityItem.Address)].", "Add")) {
                Write-MailcowHelperLog -Message "Adding anti-spam policy for mailbox [$($IdentityItem.Address)]." -Level Information

                # Execute the API call.
                $InvokeMailcowHelperRequestParams = @{
                    UriPath = $RequestUriPath
                    Method  = "Post"
                    Body    = $Body
                }
                $Result = Invoke-MailcowApiRequest @InvokeMailcowHelperRequestParams

                # Return the result.
                $Result
            }
        }
    }
}
