function Update-Fail2BanUrl {
    <#
    .SYNOPSIS
        Updates the fail2ban banlist URL.

    .DESCRIPTION
        Updates the fail2ban banlist URL.
        Gives the banlist URL /f2b-banlist?id=<banlist_id> a new random ID; the old URL stops working.

    .EXAMPLE
        Update-MHFail2BanUrl

        Gives the banlist URL /f2b-banlist?id=<banlist_id> a new random ID; the old URL stops working.

    .INPUTS
        Nothing

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Update-Fail2BanUrl.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = "High")]
    param()

    # Prepare the base Uri path.
    $UriPath = "edit/fail2ban/banlist"

    # First get the current Fail2Ban config.
    $CurrentConfig = Get-Fail2BanConfig -Raw
    Write-MailcowHelperLog -Message "Current banlist id [$($CurrentConfig.banlist_id)]." -Level Information

    # Prepare the request body.
    $Body = @{
        items = @(
            $CurrentConfig.banlist_id
        )
    }

    if ($PSCmdlet.ShouldProcess("mailcow fail2ban banlist id.", "Update")) {
        Write-MailcowHelperLog -Message "Updating mailcow fail2ban banlist id." -Level Information
        # Execute the API call.
        $InvokeMailcowApiRequestParams = @{
            UriPath = $UriPath
            Method  = "POST"
            Body    = $Body
        }
        $Result = Invoke-MailcowApiRequest @InvokeMailcowApiRequestParams

        # Get the new Fail2Ban config.
        $NewConfig = Get-Fail2BanConfig -Raw
        Write-MailcowHelperLog -Message "New banlist id [$($NewConfig.banlist_id)]." -Level Information

        # Return the result.
        $Result
    }
}
