function Get-ApiKey {
    <#
    .SYNOPSIS
        Returns one or more API keys configurations defined on the mailcow server.

    .DESCRIPTION
        Returns one or more API keys configurations defined on the mailcow server.

    .PARAMETER Id
        The id of the API key to return. If nothing is specified, all API keys are returned.

    .PARAMETER Raw
        Return the result in raw format as returned by Invoke-WebRequest.

    .EXAMPLE
        Get-MHApiKey

        Returns all API keys.

    .EXAMPLE
        Get-MHApiKey -Id 3 -Raw

        Returns the API key with id 3 in raw format.

    .INPUTS
        System.Int32[]

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Get-ApiKey.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding()]
    param(
        [Parameter(Position = 0, Mandatory = $false, ValueFromPipeline = $true, HelpMessage = "The id value of a specific OAuth client.")]
        [System.Int32[]]
        $Id,

        [Parameter(Position = 1, Mandatory = $false, HelpMessage = "Return the result in raw format as returned by Invoke-WebRequest.")]
        [System.Management.Automation.SwitchParameter]
        $Raw
    )

    begin {
        # Prepare the base Uri path.
        $UriPath = "get/api-key/"

        # If no specific id was given, use the keyword "all" to return all.
        if ($null -eq $Id) {
            $Identity = "all"
        }
        else {
            $Identity = $Id
        }
    }

    process {
        foreach ($IdentityItem in $Identity) {
            # Build full Uri.
            $RequestUriPath = $UriPath + [System.Web.HttpUtility]::UrlEncode($IdentityItem)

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
                        ID           = $Item.id
                        Description  = $Item.description
                        Access       = $Item.access
                        ApiKey       = $Item.api_key
                        AllowFrom    = $Item.allow_from
                        SkipIpCheck  = [System.Boolean][System.Int32]$Item.skip_ip_check
                        Service      = [System.Boolean][System.Int32]$Item.service
                        Active       = [System.Boolean][System.Int32]$Item.active
                        WhenCreated  = if ($Item.created) { (Get-Date -Date $Item.created) }
                        WhenModified = if ($Item.modified) { (Get-Date -Date $Item.modified) }
                    }
                    $ConvertedItem.PSObject.TypeNames.Insert(0, "MHApiKey")
                    $ConvertedItem
                }
                # Return the result in custom format.
                $ConvertedResult
            }
        }
    }
}
