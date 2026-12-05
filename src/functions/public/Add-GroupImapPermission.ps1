function Add-GroupImapPermission {
    <#
    .SYNOPSIS
        Add access permission to a mailbox via IMAP for a mailcow group.

    .DESCRIPTION
        Add access permission to a mailbox via IMAP for a mailcow group.

    .PARAMETER Id
        The id of the group for which to add permission.

    .PARAMETER Owner
        The mail address of the mailbox to grant access to.

    .PARAMETER Rights
        The rights to grant on the mailbox to the group.
        Allowed values are "Read", "Write", "Full".

    .PARAMETER Subscribe
        If specified, the IMAP folders are subscribed for all group members.

    .EXAMPLE
        Add-MHGroupImapPermission -Id 6 -Owner SharedMailbox@example.com -Rights Read -Subscribe

        Adds read permission to the mailbox 'SharedMailbox@example.com' for the members of the group with ID 6.

    .INPUTS
        System.Int64

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Add-GroupImapPermission.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Position = 0, Mandatory = $true, ValueFromPipeline = $true, HelpMessage = "The id of the group to update.")]
        [System.Int64[]]
        $Id,

        [Parameter(Position = 1, Mandatory = $true, HelpMessage = "The mail address of the mailbox to grant access to.")]
        [MailcowHelperArgumentCompleter("Mailbox")]
        [Alias("Mailbox")]
        [System.Net.Mail.MailAddress[]]
        $Owner,

        [Parameter(Position = 2, Mandatory = $true, HelpMessage = "The rights to grant on the mailbox to the group.")]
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
            # Get the current permissions granted to the specified group.
            $CurrentImapGrants = (Get-GroupImapPermission -Id $IdItem -Raw).imap_grants | Select-Object -Property owner, rights, subscribe

            # Prepare the request body.
            $Body = @{
                items = $Id
                attr  = @{
                    imap_grants = @()
                }
            }
            # Add the current imap_grants to not overwrite them.
            $Body.attr.imap_grants += $CurrentImapGrants

            foreach ($OwnerItem in $Owner) {
                # Add any new grants to the list.
                $Body.attr.imap_grants += @{
                    owner     = $OwnerItem.Address
                    rights    = $Rights.ToLower()
                    subscribe = $Subscribe.IsPresent
                }
            }

            if ($PSCmdlet.ShouldProcess("group IMAP [$Id].", "Add")) {
                Write-MailcowHelperLog -Message "Adding IMAP permission for group [$($Id -join ",")]." -Level Information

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
