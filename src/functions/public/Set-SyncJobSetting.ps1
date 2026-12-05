function Set-SyncJobSetting {
    <#
    .SYNOPSIS
        Updates global sync job settings on the mailcow server.

    .DESCRIPTION
        Updates global sync job settings on the mailcow server.

    .PARAMETER MaxParallel
        The number of imapsync processes that may run concurrently.

    .PARAMETER MaxKbPerSec
        The per-process bandwidth cap in KB/s (0 = unlimited).

    .EXAMPLE
        Set-MHSyncJobSetting -MaxParallel 32 -MaxKbPerSec 2048

        This will set the imap sync job setting to run maximum 32 jobs in parallel and maxium 2 Mbit/s per process.

    .INPUTS
        Nothing

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Set-SyncJobSetting.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Position = 0, Mandatory = $false, HelpMessage = "The number of imapsync processes that may run concurrently.")]
        [ValidateRange(0, 32)]
        [System.Byte]
        $MaxParallel,

        [Parameter(Position = 1, Mandatory = $false, HelpMessage = "The per-process bandwidth cap in KB/s (0 = unlimited).")]
        [ValidateRange(0, 10485760)]
        [System.Int32]
        $MaxKbPerSec
    )

    begin {
        # Prepare the base Uri path.
        $UriPath = "edit/imapsync_settings"
    }

    process {
        # Prepare the request body.
        $Body = @{
            # Assign all mail addresses to the "items" attribute.
            attr = @{}
        }
        if ($PSBoundParameters.ContainsKey("MaxParallel")) {
            $Body.attr.max_parallel = $MaxParallel
        }

        if ($PSBoundParameters.ContainsKey("MaxKbPerSec")) {
            $Body.attr.max_kb_per_second = $MaxKbPerSec
        }

        if ((-not $PSBoundParameters.ContainsKey("MaxParallel")) -and (-not $PSBoundParameters.ContainsKey("MaxKbPerSec"))) {
            Write-MailcowHelperLog -Message "No parameter specified." -Level Warning
        }
        else {
            if ($PSCmdlet.ShouldProcess("mailcow imapsync settings.", "Update")) {
                Write-MailcowHelperLog -Message "Updating imap sync settings." -Level Information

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
