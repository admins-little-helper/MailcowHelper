function Set-GroupImapPermission {
    <#
    .SYNOPSIS
        Sets permission to access a mailbox using IMAP for a mailcow group.

    .DESCRIPTION
        Sets permission to access a mailbox using IMAP for a mailcow group.
        Existing permissions are overwritten.

    .PARAMETER Id
        The id of the group for which to add permission.

    .PARAMETER Owner
        The mail address of the mailbox to grant access to for the group.

    .PARAMETER Rights
        The rights to grant on the mailbox to the group.
        Allowed values are "Read", "Write", "Full".

    .PARAMETER Subscribe
        If specified, the IMAP folders are subscribed for the group members.

    .EXAMPLE
        Set-MHGroupImapPermission -Id 6 -Owner SharedMailbox@example.com -Rights Read -Subscribe

        Sets read permission to the mailbox 'SharedMailbox@example.com' for the members of the group with ID 6.

    .INPUTS
        System.Int64

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Set-GroupImapPermission.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = "High")]
    param(
        [Parameter(Position = 0, Mandatory = $true, ValueFromPipeline = $true, HelpMessage = "The id of the group to update.")]
        [System.Int64[]]
        $Id,

        [Parameter(Position = 1, Mandatory = $true, HelpMessage = "The new name (unique per domain) of the group.")]
        [MailcowHelperArgumentCompleter("Mailbox")]
        [Alias("Mailbox")]
        [System.Net.Mail.MailAddress[]]
        $Owner,

        [Parameter(Position = 2, Mandatory = $true, HelpMessage = "A new description for the group.")]
        [ValidateSet("Read", "Write", "Full")]
        [System.String]
        $Rights,

        [Parameter(Position = 3, Mandatory = $false, HelpMessage = "Subscribe the mailbox folder for every group member.")]
        [System.Management.Automation.SwitchParameter]
        $Subscribe
    )

    begin {
        # Prepare the base Uri path.
        $UriPath = "edit/mailbox-group"
    }

    process {
        foreach ($IdItem in $Id) {
            # Prepare the request body.
            $Body = @{
                items = $Id
                attr  = @{
                    imap_grants = @()
                }
            }

            foreach ($OwnerItem in $Owner) {
                $Body.attr.imap_grants += @{
                    owner     = $OwnerItem.Address
                    rights    = $Rights.ToLower()
                    subscribe = $Subscribe.IsPresent
                }
            }

            if ($PSCmdlet.ShouldProcess("group [$Id].", "Update")) {
                Write-MailcowHelperLog -Message "Updating group [$($Id -join ",")]." -Level Information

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
}
