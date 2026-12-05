function Set-SyncJobSource {
    <#
    .SYNOPSIS
        Updates a sync job source configuration on the mailcow server.

    .DESCRIPTION
        Updates a sync job source configuration on the mailcow server.

    .PARAMETER Id
        The ID number for the sync job source to update.

    .PARAMETER Name
        The name of the sync job source.

    .PARAMETER Description
        Free text shown in the UI, max. 255 characters.

    .PARAMETER Hostname
        The hostname of the remote mail server from where to sync

    .PARAMETER Port
        The IMAP port number on the remote mail server.

    .PARAMETER Encryption
        The type of encryption to use for the remote mail server.

    .PARAMETER SkipVerifyCert
        If specified, disables the server certificate check.

    .PARAMETER AuthenticationType
        Authentication mechanism.

    .PARAMETER OAuthFlow
        XOAUTH2 grant type.

    .PARAMETER OAuthAuthorizeEndpoint
        Authorize URL, required for authorization_code. Must be an https:// URL without credentials and with a valid hostname.

    .PARAMETER OAuthTokenEndpoint
        Token URL, required for XOAUTH2. Must be an https:// URL without credentials and with a valid hostname.

    .PARAMETER OAuthUserinfoEndpoint
        Optional identity endpoint for authorization_code (used when the token response has no usable id_token). Must be an https:// URL without credentials and with a valid hostname.

    .PARAMETER OAuthClientId
        OAuth2 client id, required for XOAUTH2.

    .PARAMETER OAuthClientSecret
        OAuth2 client secret.

    .PARAMETER OAuthScope
        OAuth2 scope, required for XOAUTH2.

    .PARAMETER OAuthExtraParams
        Optional extra token request parameters

    .PARAMETER Scope
        The target scope.

    .PARAMETER Domain
        The name of the domain when scope is domain.

    .PARAMETER Mailbox
        The mail address of the mailbox when scope is user.

    .PARAMETER Enable
        Enable or disable the sync job source.

    .EXAMPLE
        Set-MHSyncJobSource -Id 3 -Port 993 -SkipVerifyCert

        Sets port to number 993 and enables to skip certificate checks for the sync job source with id 3.

    .INPUTS
        System.Int32[]

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Set-SyncJobSource.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Mandatory = $true, ValueFromPipeline = $true, HelpMessage = "The ID number for the sync job to update.")]
        [System.Int32]
        $Id,

        [Parameter(Mandatory = $false, HelpMessage = "The name of the sync job source.")]
        [ValidateLength(1, 100)]
        [System.String]
        $Name,

        [Parameter(Mandatory = $false, HelpMessage = "Free text shown in the UI, max. 255 characters.")]
        [ValidateLength(1, 255)]
        [System.String]
        $Description,

        [Parameter(Mandatory = $false, HelpMessage = "The hostname of the remote mail server from where to sync.")]
        [ValidateLength(1, 253)]
        [System.String]
        $Hostname,

        [Parameter(Mandatory = $false, HelpMessage = "The IMAP port number on the remote mail server.")]
        [ValidateRange(1, 65535)]
        [System.Int32]
        $Port = 993,

        [Parameter(Mandatory = $false, HelpMessage = "The type of encryption to use for the remote mail server.")]
        [ValidateSet("TLS", "SSL", "PLAIN")]
        [System.String]
        $Encryption = "TLS",

        [Parameter(Mandatory = $false, Helpmessage = "If specified, disables the server certificate check.")]
        [System.Management.Automation.SwitchParameter]
        $SkipVerifyCert,

        [Parameter(Mandatory = $false, HelpMessage = "Authentication mechanism.")]
        [ValidateSet("PLAIN", "LOGIN", "CRAM-MD5", "XOAUTH2")]
        [System.String]
        $AuthenticationType = "LOGIN",

        [Parameter(Mandatory = $false, HelpMessage = "XOAUTH2 grant type.")]
        [ValidateSet("client_credentials", "authorization_code")]
        [System.String]
        $OAuthFlow = "client_credentials",

        [Parameter(Mandatory = $false, HelpMessage = "Authorize URL, required for authorization_code. Must be an https:// URL without credentials and with a valid hostname.")]
        [System.Uri]
        $OAuthAuthorizeEndpoint,

        [Parameter(Mandatory = $false, HelpMessage = "Token URL, required for XOAUTH2. Must be an https:// URL without credentials and with a valid hostname.")]
        [System.Uri]
        $OAuthTokenEndpoint,

        [Parameter(Mandatory = $false, HelpMessage = "Optional identity endpoint for authorization_code (used when the token response has no usable id_token). Must be an https:// URL without credentials and with a valid hostname.")]
        [System.Uri]
        $OAuthUserinfoEndpoint,

        [Parameter(Mandatory = $false, HelpMessage = "OAuth2 client id, required for XOAUTH2.")]
        [System.String]
        $OAuthClientId,

        [Parameter(Mandatory = $false, HelpMessage = "OAuth2 client secret.")]
        [System.Security.SecureString]
        $OAuthClientSecret,

        [Parameter(Mandatory = $false, HelpMessage = "OAuth2 scope, required for XOAUTH2.")]
        [System.String]
        $OAuthScope,

        [Parameter(Mandatory = $false, HelpMessage = "Optional extra token request parameters.")]
        [System.Collections.Hashtable]
        $OAuthExtraParams,

        [Parameter(Mandatory = $false, HelpMessage = "The target scope.")]
        [ValidateSet("All", "Domain", "User")]
        [System.String]
        $Scope = "All",

        [Parameter(Mandatory = $false, HelpMessage = "The name of the domain when scope is domain.")]
        [MailcowHelperArgumentCompleter("Domain")]
        [System.String[]]
        $Domain,

        [Parameter(Mandatory = $false, ValueFromPipeline = $true, HelpMessage = "The mail address of the mailbox when scope is user.")]
        [MailcowHelperArgumentCompleter("Mailbox")]
        [System.Net.Mail.MailAddress[]]
        $Mailbox,

        [Parameter(Mandatory = $false, HelpMessage = "Enable or disable the sync job.")]
        [System.Management.Automation.SwitchParameter]
        $Enable
    )

    begin {
        # Prepare the base Uri path.
        $UriPath = "edit/syncjob_source"
    }

    process {
        # Prepare the RequestUri path.
        $RequestUriPath = $UriPath

        # Get the current SyncJob by the specified id value.
        $SyncJobSourceConfiguration = Get-SyncJobSource -Verbose | Where-Object { $_.id -eq $Id }

        # Prepare the request body.
        $Body = @{
            items = $Id
            attr  = $SyncJobSourceConfiguration
        }

        # Set values based on what was provided by parameters.
        if ($PSBoundParameters.ContainsKey("Name")) {
            $Body.attr.name = $Name.Trim()
        }
        if ($PSBoundParameters.ContainsKey("Description")) {
            $Body.attr.description = $Description.Trim()
        }
        if ($PSBoundParameters.ContainsKey("Hostname")) {
            $Body.attr.host = $Hostname.Trim()
        }
        if ($PSBoundParameters.ContainsKey("Port")) {
            $Body.attr.port = $Port.ToString()
        }
        if ($PSBoundParameters.ContainsKey("Encryption")) {
            $Body.attr.enc = $Encryption.ToUpper() # must be upper case, because otherwise "access_denied" is returned.
        }
        if ($PSBoundParameters.ContainsKey("SkipVerifyCert")) {
            $Body.attr.verify_cert = if ( $SkipVerifyCert.IsPresent) { "0" } else { "1" }
        }
        if ($PSBoundParameters.ContainsKey("AuthenticationType")) {
            $Body.attr.auth_type = $AuthenticationType
        }
        if ($PSBoundParameters.ContainsKey("OAuthFlow")) {
            $Body.attr.oauth_flow = $OAuthFlow
        }
        if ($PSBoundParameters.ContainsKey("OAuthAuthorizeEndpoint")) {
            $Body.attr.oauth_authorize_endpoint = $OAuthAuthorizeEndpoint
        }
        if ($PSBoundParameters.ContainsKey("OAuthTokenEndpoint")) {
            $Body.attr.oauth_token_endpoint = $OAuthTokenEndpoint
        }
        if ($PSBoundParameters.ContainsKey("OAuthUserinfoEndpoint")) {
            $Body.attr.oauth_userinfo_endpoint = $OAuthUserinfoEndpoint
        }
        if ($PSBoundParameters.ContainsKey("OAuthClientId")) {
            $Body.attr.oauth_client_id = $OAuthClientId
        }
        if ($PSBoundParameters.ContainsKey("OAuthClientSecret")) {
            $Body.attr.oauth_client_secret = $OAuthClientSecret | ConvertFrom-SecureString -AsPlainText
        }
        if ($PSBoundParameters.ContainsKey("OAuthScope")) {
            $Body.attr.oauth_scope = $OAuthScope
        }
        if ($PSBoundParameters.ContainsKey("OAuthExtraParams")) {
            $Body.attr.oauth_extra_params = $OAuthExtraParams
        }
        if ($PSBoundParameters.ContainsKey("Scope")) {
            $Body.attr.scope = $Scope
        }
        if ($PSBoundParameters.ContainsKey("Domain")) {
            $Body.attr.domains = $Domain
        }
        if ($PSBoundParameters.ContainsKey("Mailbox")) {
            $Body.attr.users = foreach ($Item in $Mailbox) { $Item.Address }
        }
        if ($PSBoundParameters.ContainsKey("Enable")) {
            $Body.attr.active = $Enable.IsPresent
        }

        if ($PSCmdlet.ShouldProcess("[$($Id -join ",")].", "Update sync job source")) {
            Write-MailcowHelperLog -Message "Updating sync job id [$($Id -join ",")]." -Level Information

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
