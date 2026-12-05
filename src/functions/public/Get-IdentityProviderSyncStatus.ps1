function Get-IdentityProviderSyncStatus {
    <#
    .SYNOPSIS
        Returns the status of the identity sync from the configured identity provider.

    .DESCRIPTION
        Returns the status of the identity sync from the configured identity provider.

    .PARAMETER Raw
        Return the result in raw format as returned by Invoke-WebRequest.

    .EXAMPLE
        Get-MHIdentityProviderSyncStatus

        Returns the status of the identity sync.

    .INPUTS
        Nothing

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Get-IdentityProviderSyncStatus.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding()]
    param(
        [Parameter(Position = 0, Mandatory = $false, HelpMessage = "Return the result in raw format as returned by Invoke-WebRequest.")]
        [System.Management.Automation.SwitchParameter]
        $Raw
    )

    # Prepare the base Uri path.
    $UriPath = "get/identity-provider/sync-status"

    # Execute the API call.
    $Result = Invoke-MailcowApiRequest -UriPath $UriPath

    # Return result.
    if ($Raw.IsPresent) {
        # Return the result in raw format.
        $Result
    }
    else {
        # Prepare the result in a custom format.
        $ConvertedResult = foreach ($Item in $Result) {
            $ConvertedItem = [PSCustomObject]@{
                Provider    = $Item.provider
                CanSync     = $Item.can_sync
                SyncEnabled = $Item.sync_enabled
                Counts      = [PSCustomObject]@{
                    Accounts    = $Item.counts.accounts
                    Linked      = $Item.counts.linked
                    IdpDisabled = $Item.counts.idp_disabled
                    Missing     = $Item.counts.missing
                }
                Runs        = foreach ($RunItem in $Item.runs) {
                    $ConvertedRunItem = [PSCustomObject]@{
                        ID           = $RunItem.id
                        Provider     = $RunItem.provider
                        Mode         = $RunItem.mode
                        Status       = $RunItem.status
                        RequestedBy  = $RunItem.requested_by
                        WhenCreated  = if ($null -ne $RunItem.created) { Get-Date $RunItem.created }
                        WhenStarted  = if ($null -ne $RunItem.started) { Get-Date $RunItem.started }
                        WhenFinished = if ($null -ne $RunItem.finished) { Get-Date $RunItem.finished }
                        Summary      = $RunItem.summary
                    }
                    $ConvertedRunItem
                }
            }
            $ConvertedItem.PSObject.TypeNames.Insert(0, "MHIdPSyncStatus")
            $ConvertedItem
        }
        # Return the result in custom format.
        $ConvertedResult
    }
}
