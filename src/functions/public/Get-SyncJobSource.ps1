function Get-SyncJobSource {
    <#
    .SYNOPSIS
        Get information about a sync job source.

    .DESCRIPTION
        Get information about a sync job source.

    .PARAMETER Id
        The id of the sync job source or 'all' to get all sync job sources.

    .PARAMETER Raw
        Return the result in raw format as returned by Invoke-WebRequest.

    .EXAMPLE
        Get-MHSyncJobSource

        Returns all sync job sources.

    .EXAMPLE
        Get-MHSyncJobSource -id 2

        Returns information for sync job with id 2.

    .INPUTS
        Nothing

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Get-SyncJobSource.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding()]
    param(
        [Parameter(Position = 0, Mandatory = $false, HelpMessage = "The id of the sync job source or 'all' to get all sync job sources.")]
        [System.String]
        $Id = "all",

        [Parameter(Position = 1, Mandatory = $false, HelpMessage = "Return the result in raw format as returned by Invoke-WebRequest.")]
        [System.Management.Automation.SwitchParameter]
        $Raw
    )

    # Prepare the base Uri path.
    $UriPath = "get/syncjob_source/$Id"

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
                ID                      = $Item.id
                Name                    = $Item.name
                Description             = $Item.description
                SourceHost              = $Item.host
                SourcePort              = $Item.port
                SourceEncryption        = $Item.enc
                CreatedBy               = $Item.created_by
                Scope                   = $Item.scope
                VerifyCert              = [System.Boolean][System.Int32]$Item.verify_cert
                AuthType                = $Item.auth_type
                OauthFlow               = $Item.oauth_flow
                OauthTokenEndpoint      = $Item.oauth_token_endpoint
                OauthAuthorizeEndpoint  = $Item.oauth_authorize_endpoint
                OauthUserinfoEndpoint   = $Item.oauth_userinfo_endpoint
                OauthClientId           = $Item.oauth_client_id
                OauthCcope              = $Item.oauth_scope
                OauthExtraParams        = $Item.oauth_extra_params
                OauthTokenExpires       = $Item.oauth_token_expires
                OauthLastRefreshError   = $Item.oauth_last_refresh_error
                OauthLastRefreshAttempt = $Item.oauth_last_refresh_attempt
                WhenCreated             = if ($Item.created) { (Get-Date -Date $Item.created) }
                WhenModified            = if ($Item.modified) { (Get-Date -Date $Item.modified) }
                Active                  = [System.Boolean][System.Int32]$Item.active
                Domains                 = $Item.domains
                Users                   = $Item.users
                CanEdit                 = $Item.can_edit
                HasClientSecret         = $Item.has_client_secret
                HasAccessToken          = $Item.has_access_token
            }
            $ConvertedItem.PSObject.TypeNames.Insert(0, "MHSyncJobSource")
            $ConvertedItem
        }
        # Return the result in custom format.
        $ConvertedResult
    }
}