function Remove-Group {
    <#
    .SYNOPSIS
        Delete one or more groups.

    .DESCRIPTION
        Delete one or more groups.

    .PARAMETER Id
        The mail address of the group to be deleted.

    .EXAMPLE
        Remove-MHGroup -Identity 7

        Deletes the group with id 7.

    .INPUTS
        System.Int64[]

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Remove-Group.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = "High")]
    param(
        [Parameter(Position = 0, Mandatory = $true, ValueFromPipeline = $true, HelpMessage = "The id of the group to delete.")]
        [System.Int64[]]
        $Id
    )

    begin {
        # Prepare the base Uri path.
        $UriPath = "delete/mailbox-group"
    }

    process {
        foreach ($IdItem in $Id) {
            # Prepare the RequestUri path.
            $RequestUriPath = $UriPath

            # Prepare the request body.
            $Body = $IdItem

            if ($PSCmdlet.ShouldProcess("group [$IdItem].", "Delete")) {
                Write-MailcowHelperLog -Message "Deleting group [$IdItem]." -Level Warning

                # Execute the API call.
                $InvokeMailcowApiRequestParams = @{
                    UriPath = $RequestUriPath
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
