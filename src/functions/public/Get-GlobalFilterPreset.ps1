function Get-GlobalFilterPreset {
    <#
    .SYNOPSIS
        Returns the example presets of the UI.

    .DESCRIPTION
        Returns the example presets of the UI.

    .PARAMETER FilterType
        The type of filter presets to return.
        Allowed values: Rspamd, Sieve

    .PARAMETER Raw
        Return the result in raw format as returned by Invoke-WebRequest.

    .EXAMPLE
        Get-MHGlobalFilterPreset

        Returns the example presets of the UI.

    .INPUTS
        Nothing

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Get-GlobalFilterPreset.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding()]
    param(
        [Parameter(Position = 0, Mandatory = $true, HelpMessage = "The type of filter presets to return.")]
        [ValidateSet("Rspamd", "Sieve")]
        $FilterType,

        [Parameter(Position = 1, Mandatory = $false, HelpMessage = "Return the result in raw format as returned by Invoke-WebRequest.")]
        [System.Management.Automation.SwitchParameter]
        $Raw
    )

    # Build full Uri.
    $UriPath = "get/presets/"

    # Prepare the RequestUri path.
    $RequestUriPath = $UriPath + $FilterType.ToLower()

    # Execute the API call.
    $Result = Invoke-MailcowApiRequest -UriPath $RequestUriPath

    # Return result.
    if ($Raw.IsPresent) {
        # Return the result in raw format.
        $Result
    }
    else {
        # Prepare the result in a custom format.
        $ConvertedResult = foreach ($Item in $Result) {
            $ConvertedItem = [PSCustomObject]@{
                Name     = $Item.name
                Headline = $Item.headline
                Content  = $Item.content
            }
            $ConvertedItem.PSObject.TypeNames.Insert(0, "MHGlobalFilterPreset")
            $ConvertedItem
        }
        # Return the result in custom format.
        $ConvertedResult
    }
}