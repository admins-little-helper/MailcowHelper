function Remove-GroupImapPermission {
    <#
    .SYNOPSIS
        Remove permission to access a mailbox using IMAP for a mailcow group.

    .DESCRIPTION
        Remove permission to access a mailbox using IMAP for a mailcow group.

    .PARAMETER Id
        The id of the group for which to remove permission.

    .PARAMETER Owner
        The mail address of the mailbox from where to remove access permission for the group.

    .EXAMPLE
        Remove-MHGroupImapPermission -Id 6 -Owner SharedMailbox@example.com

        Removes access to mailbox 'SharedMailbox@example.com' for members of group with id 6.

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
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Position = 0, Mandatory = $true, ValueFromPipeline = $true, HelpMessage = "The id of the group to update.")]
        [System.Int64[]]
        $Id,

        [Parameter(Position = 1, Mandatory = $true, HelpMessage = "The new name (unique per domain) of the group.")]
        [MailcowHelperArgumentCompleter("Mailbox")]
        [Alias("Mailbox")]
        [System.Net.Mail.MailAddress[]]
        $Owner
    )

    begin {
        # Prepare the base Uri path.
        $UriPath = "edit/mailbox-group"
    }

    process {
        foreach ($IdItem in $Id) {
            # Get the current imap_grants of the group.
            Write-MailcowHelperLog -Message "Get current imap_grants for group id [$IdItem]."
            [Array]$CurrentImapGrants = (Get-GroupImapPermission -Id $IdItem -Raw).imap_grants | Select-Object -Property owner, rights, subscribe

            # Prepare the request body.
            $Body = @{
                items = $Id
                attr  = @{
                    # Set the imap_grants to what it is currently.
                    imap_grants = $CurrentImapGrants
                }
            }

            # Remove any entry from imap_grants where the owner matches.
            foreach ($OwnerItem in $Owner) {
                if ($Body.attr.imap_grants.Owner -contains $OWnerItem.Address) {
                    # Remove the owner in $OwnerItem from the list of granted IMAP permission.
                    Write-MailcowHelperLog -Message "Remove entry for owner [$($OwnerItem.Address)]."
                    [Array]$Body.attr.imap_grants = $Body.attr.imap_grants | Where-Object { $_.Owner -ne $OwnerItem.Address }
                }
                else {
                    Write-MailcowHelperLog -Message "No IMAP permission entry for owner [$($OwnerItem.Address)]." -Level Information
                }
            }

            # Check wheter anything was changed.
            if ($CurrentImapGrants.count -eq $Body.attr.imap_grants.count) {
                Write-MailcowHelperLog -Message "Nothing was changed." -Level Warning
            }
            else {
                if ($PSCmdlet.ShouldProcess("group [$Id].", "Update")) {
                    # Make sure imap_grants is an array.
                    if ($Body.attr.imap_grants.count -eq 0) { $Body.attr.imap_grants = @() }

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
}
