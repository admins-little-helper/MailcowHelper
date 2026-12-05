function Get-SyncJobSetting {
    <#
    .SYNOPSIS
        Get the global sync job settings from mailcow server.

    .DESCRIPTION
        Get the global sync job settings from mailcow server.

    .PARAMETER Raw
        Return the result in raw format as returned by Invoke-WebRequest.

    .EXAMPLE
        Get-MHSyncJobSetting

        Returns global sync job settings.

    .INPUTS
        Nothing

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Get-SyncJobSetting.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding()]
    param(
        [Parameter(Position = 0, Mandatory = $false, HelpMessage = "Return the result in raw format as returned by Invoke-WebRequest.")]
        [System.Management.Automation.SwitchParameter]
        $Raw
    )

    # Prepare the base Uri path.
    $UriPath = "get/imapsync_settings"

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
                MaxParallel    = $Item.max_parallel
                MaxBytesPerSec = $Item.max_bytes_per_second
                MaxKbPerSec    = $Item.max_kb_per_second
            }
            $ConvertedItem.PSObject.TypeNames.Insert(0, "MHSyncJobSetting")
            $ConvertedItem
        }
        # Return the result in custom format.
        $ConvertedResult
    }
}