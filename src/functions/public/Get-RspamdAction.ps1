function Get-RspamdAction {
    <#
    .SYNOPSIS
        Returns how many messages Rspamd handled with each action.

    .DESCRIPTION
        Returns how many messages Rspamd handled with each action.
        Greylisted messages count as soft reject.

    .PARAMETER Raw
        Return the result in raw format as returned by Invoke-WebRequest.

    .EXAMPLE
        Get-MHRspamdAction

        Returns how many messages Rspamd handled with each action.

    .INPUTS
        Nothing

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Get-RspamdAction.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding()]
    param(
        [Parameter(Position = 0, Mandatory = $false, HelpMessage = "Return the result in raw format as returned by Invoke-WebRequest.")]
        [System.Management.Automation.SwitchParameter]
        $Raw
    )

    # Prepare the base Uri path.
    $UriPath = "get/rspamd/actions"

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
                Action = $Item[0]
                Count  = $Item[1]
            }
            $ConvertedItem.PSObject.TypeNames.Insert(0, "MHRspamdAction")
            $ConvertedItem
        }
        # Return the result in custom format.
        $ConvertedResult
    }
}