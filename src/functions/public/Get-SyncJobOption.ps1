function Get-SyncJobOption {
    <#
    .SYNOPSIS
        Returns the allowed imapsync options in a sync job.

    .DESCRIPTION
        Returns the allowlist of imapsync options accepted in a sync job's 'custom_params' as option.
        Rule:
        true = requires a non-empty values
        false = flag without value
        string = regular expression the whole value must match.

    .PARAMETER Raw
        Return the result in raw format as returned by Invoke-WebRequest.

    .EXAMPLE
        Get-MHSyncJobOption

        Returns the allowed imapsync options in a sync job.

    .INPUTS
        Nothing

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Get-SyncJobOption.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding()]
    param(
        [Parameter(Position = 0, Mandatory = $false, HelpMessage = "Return the result in raw format as returned by Invoke-WebRequest.")]
        [System.Management.Automation.SwitchParameter]
        $Raw
    )

    # Prepare the base Uri path.
    $UriPath = "get/syncjob_options"

    # Execute the API call.
    $Result = Invoke-MailcowApiRequest -UriPath $UriPath

    # Return result.
    if ($Raw.IsPresent) {
        # Return the result in raw format.
        $Result
    }
    else {
        # Prepare the result in a custom format.
        $ResultHT = @{}
        $Result.PSObject.Properties | ForEach-Object { $ResultHT[$_.Name] = $_.Value }

        $ConvertedResult = foreach ($Item in ($ResultHT.GetEnumerator())) {
            $ConvertedItem = $Item
            $ConvertedItem.PSObject.TypeNames.Insert(0, "MHSyncJobOption")
            $ConvertedItem
        }
    }
    # Return the result in custom format.
    $ConvertedResult
}