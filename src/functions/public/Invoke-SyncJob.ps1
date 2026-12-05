function Invoke-SyncJob {
    <#
    .SYNOPSIS
        Triggers the specified sync job by moving it to the front of the job queue.

    .DESCRIPTION
        Triggers the specified sync job by moving it to the front of the job queue.

    .PARAMETER Id
        The id of the sync job to move to the front of the queue.

    .EXAMPLE
        Invoke-MHSyncJob -Id 3

        This will move sync job with id 3 to the front of the queue.

    .INPUTS
        Nothing

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Invoke-SyncJob.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Position = 0, Mandatory = $true, ValueFromPipeline = $true, HelpMessage = "The id of the sync job to move to the front of the queue.")]
        [System.Int64[]]
        $Id
    )

    begin {
        # Prepare the base Uri path.
        $UriPath = "edit/syncjob/run_next"
    }

    process {
        # Make an API call for each ID.
        foreach ($IdItem in $Id) {
            # Prepare the request body.
            $Body = @{
                items = $IdItem.ToSTring()
                attr  = @{}
            }
        }

        if ($PSCmdlet.ShouldProcess("sync job queue.", "Move sync job")) {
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
