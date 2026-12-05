function Invoke-QuarantineItemAction {
    <#
    .SYNOPSIS
        Release or learn quarantined messages.

    .DESCRIPTION
        Release or learn quarantined messages.
        Release and LearnHam both deliver the message, delete the item and learn it as ham
        LearnSpam deletes it and learns it as spam.

    .PARAMETER Id
        The id of a the quarantimed item to act on.

    .PARAMETER Action
        The action to execute on the specified quarantined item.
        Allowed values: "Release", "LearnHam", "LearnSpam"

    .EXAMPLE
        Invoke-MHQuarantineItemAction -Id 33, 34 -Release

        Release quarantined items with id 33 and 34.

    .INPUTS
        System.Int32[]

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Invoke-QuarantineItemAction.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Position = 0, Mandatory = $true, ValueFromPipeline = $true, HelpMessage = "The id of a relay host entry to update.")]
        [System.Int32[]]
        $Id,

        [Parameter(Position = 1, Mandatory = $true, HelpMessage = "The action to execute on the specified quarantined item.")]
        [ValidateSet("Release", "LearnHam", "LearnSpam")]
        [System.String]
        $Action
    )

    begin {
        # Prepare the base Uri path.
        $UriPath = "edit/qitem"
    }

    process {
        # Prepare the request body.
        $Body = @{
            items = $Id
            attr  = @{
                # Set the action diretly. That's the easy way.
                # action = $Action.ToLower()
                # Set the action but give a better output on the console.
                action = switch ($Action) {
                    "Release" {
                        Write-MailcowHelperLog -Message "Release the message to recipient's inbox." -Level Information
                        'release'
                        break
                    }
                    "LearnHam" {
                        Write-MailcowHelperLog -Message "Release the message to recipient's inbox and learn it as ham." -Level Information
                        'learnham'
                        break
                    }
                    "LearnSpam" {
                        Write-MailcowHelperLog -Message "Delete the message and learn it as spam." -Level Information
                        'learnspam'
                        break
                    }
                }
            }
        }

        if ($PSCmdlet.ShouldProcess("quarantine item(s) [$($Id -join ",")].", "Update")) {
            Write-MailcowHelperLog -Message "Updating quarantine item(s) [$($Id -join ",")]." -Level Information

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