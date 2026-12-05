function Get-MailboxAntiSpamPolicy {
    <#
    .SYNOPSIS
        Get blacklist or whitelist policies for a mailbox.

    .DESCRIPTION
        Get blacklist or whitelist policies for a mailbox.

    .PARAMETER Identity
        The mail address of the mailbox for which to get information.

    .PARAMETER ListType
        Either blacklist or whitelist.
        Allowed values are: "Blacklist", "Whitelist"

    .PARAMETER Raw
        Return the result in raw format as returned by Invoke-WebRequest.

    .EXAMPLE
        Get-MHMailboxAntiSpamPolicy -Identity user1@example.com -ListType Whitelist

        Returns whitelist policies for user1@example.com

    .EXAMPLE
        Get-MHMailboxAntiSpamPolicy -ListType Blacklist

        Returns blacklits policies for all mailboxes.

    .INPUTS
        System.Net.Mail.MailAddress[]

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Get-MailboxAntiSpamPolicy.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding()]
    param(
        [Parameter(ParameterSetName = "Identity", Position = 0, Mandatory = $false, ValueFromPipeline = $true, HelpMessage = "The mail address of the mailbox for which to get information.")]
        [MailcowHelperArgumentCompleter("Mailbox")]
        [Alias("Mailbox")]
        [System.Net.Mail.MailAddress[]]
        $Identity,

        [Parameter(Position = 1, Mandatory = $true, HelpMessage = "If specified, returns the blacklist records for the specified domain.")]
        [ValidateSet("Blacklist", "Whitelist")]
        [System.String]
        $ListType,

        [Parameter(Position = 2, Mandatory = $false, HelpMessage = "Return the result in raw format as returned by Invoke-WebRequest.")]
        [System.Management.Automation.SwitchParameter]
        $Raw
    )

    begin {
        switch ($ListType) {
            "Blacklist" {
                $UriPath = "get/policy_bl_mailbox/"
                break
            }
            "Whitelist" {
                $UriPath = "get/policy_wl_mailbox/"
                break
            }
            default {
                # Should not reach this point.
                throw "Error: Unknown listtype specified!"
            }
        }

        if ([System.String]::IsNullOrEmpty($Identity)) {
            # Get all mailboxes.
            [System.Net.Mail.MailAddress[]]$Mailboxes = (Get-Mailbox).Username
        }
        else {
            # Get the specified mailbox(s).
            $Mailboxes = $Identity
        }
    }

    process {
        # Get specified list for each mailbox.
        foreach ($MailboxItem in $Mailboxes) {
            # Build full Uri.
            $RequestUriPath = $UriPath + [System.Web.HttpUtility]::UrlEncode($MailboxItem.Address.ToLower())

            # Execute the API call.
            $Result = Invoke-MailcowApiRequest -UriPath $RequestUriPath

            # Return result.
            if (-not [System.String]::IsNullOrEmpty($Result)) {
                $ListCount = ($Result | Measure-Object).Count
                Write-MailcowHelperLog -Message "[$MailboxItem] returned [$ListCount] policies."

                if ($Raw.IsPresent) {
                    # Return the result in raw format.
                    $Result
                }
                else {
                    # Prepare the result in a custom format.
                    $ConvertedResult = foreach ($Item in $Result) {
                        $ConvertedItem = [PSCustomObject]@{
                            Object = $Item.object
                            Value  = $Item.value
                            PrefId = $Item.prefid
                        }
                        $ConvertedItem.PSObject.TypeNames.Insert(0, "MHMailboxAntiSpamPolicy")
                        $ConvertedItem
                    }
                    # Return the result in custom format.
                    $ConvertedResult
                }
            }
        }
    }
}
