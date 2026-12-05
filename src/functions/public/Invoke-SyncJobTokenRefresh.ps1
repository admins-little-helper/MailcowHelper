function Invoke-SyncJobTokenRefresh {
    <#
    .SYNOPSIS
        Force an OAuth2 access-token refresh for a XOAUTH2 client_credentials source.

    .DESCRIPTION
        Force an OAuth2 access-token refresh for a XOAUTH2 client_credentials source.

    .PARAMETER Id
        The id of the sync source using oauth for which to refresh the token.

    .EXAMPLE
        Invoke-MHSyncJobTokenRefresh -Id 3

        This will force a refresh of the OAuth2 access-token of sync source with id 3.

    .INPUTS
        Nothing

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Invoke-SyncJobTokenRefresh.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Position = 0, Mandatory = $true, ValueFromPipeline = $true, HelpMessage = "The id of the sync source using oauth for which to refresh the token.")]
        [System.Int64[]]
        $Id
    )

    begin {
        # Prepare the base Uri path.
        $UriPath = "edit/syncjob_source/refresh_token"
    }

    process {
        # Make an API call for each ID.
        foreach ($IdItem in $Id) {
            # Prepare the request body.
            $Body = @{
                items = $IdItem.ToSTring()
            }

            if ($PSCmdlet.ShouldProcess("sync_source $IdItem.", "Force token refresh")) {
                Write-MailcowHelperLog -Message "Force token refresh." -Level Information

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
