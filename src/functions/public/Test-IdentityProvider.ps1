function Test-IdentityProvider {
    <#
    .SYNOPSIS
        Tests the connection to the configured identity-provider using the stored data.

    .DESCRIPTION
        Tests the connection to the configured identity-provider using the stored data.

    .EXAMPLE
        Test-MHIdentityProvider

        Tests the connection to the configured identity-provider using the stored data.

    .INPUTS
        Nothing

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Test-IdentityProvider.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding()]
    param()

    # Prepare the base Uri path.
    $UriPath = "edit/identity-provider-test"

    # Prepare the request body.
    $Body = (Get-MHIdentityProvider -Raw)

    Write-MailcowHelperLog -Message "Test identity-provider connection using current settings for authsource [$($Body.authsource)]." -Level Information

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
