function Set-GlobalQuarantineSetting {
    <#
    .SYNOPSIS
        Updates the global quarantine settings.

    .DESCRIPTION
        Updates the global quarantine settings.

        Important note: Values not specified are reset to default values. This is a limitation of the API.
        Also it is not possible to retrieve the current settings via API. So use on your own risk and know what you do.

    .PARAMETER RetentionSize
        The number of items kept per mailbox; 0 disables the quarantine. Default by MailcowHelper is 10000.

    .PARAMETER MaxItemSize
        The maximum size in MiB of a quarantined message; 0 disables the quarantine. Default by MailcowHelper is 100 MiB.

    .PARAMETER MaxScore
        Disables notification for messages with a higher spam score; empty = no limit.

    .PARAMETER MaxAge
        The number of days an item is kept; 0 or less becomes 365. Default by MailcowHelper is 365 days.

    .PARAMETER ReleaseFormat
        Deliver released messages as they are or as an attachment of a new message. Default is 'Raw'.

    .PARAMETER ExcludeDomain
        The name of the domain or alias domain to exclude from quarantine.

    .PARAMETER Sender
        The sender address to use for notification.

    .PARAMETER Subject
        The subject of the notification.

    .PARAMETER BccNotfication
        The address that gets a copy of every notification

    .PARAMETER RedirectRecipient
        The address that gets all notifications instead of the mailbox.

    .PARAMETER HtmlTemplate
        HTML template of the notification.

    .EXAMPLE
        Set-MHGlobalQuarantineSetting -MaxAge 90

        Set the global quarantine to keep messages for a maximum of 90 days. All other values are reset to default.

    .EXAMPLE
        $HTMLTemplate = Get-Content -Path C:\Temp\MyNotifcationTemplate.html
        Set-MHGlobalQuarantineSetting -HTMLTemplate $HTMLTemplate

        Set the global quarantine HTML Template to the content of C:\Temp\MyNotifcationTemplate.html

    .INPUTS
        Nothing

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Set-GlobalQuarantineSetting.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = "High")]
    param(
        [Parameter(Position = 0, Mandatory = $false, HelpMessage = "The number of items kept per mailbox; 0 disables the quarantine. Default by MailcowHelper is 10000.")]
        [System.Int64]
        $RetentionSize = 10000,

        [Parameter(Position = 1, Mandatory = $false, HelpMessage = "The maximum size in MiB of a quarantined message; 0 disables the quarantine. Default by MailcowHelper is 100 MiB.")]
        [System.Int64]
        $MaxItemSize = 100,

        [Parameter(Position = 2, Mandatory = $false, HelpMessage = "Disables notification for messages with a higher spam score; empty = no limit.")]
        [System.Int64]
        $MaxScore,

        [Parameter(Position = 3, Mandatory = $false, HelpMessage = "The number of days an item is kept; 0 or less becomes 365. Default by MailcowHelper is 365 days.")]
        [System.Int64]
        $MaxAge = 365,

        [Parameter(Position = 4, Mandatory = $false, HelpMessage = "Deliver released messages as they are or as an attachment of a new message. Default is 'Raw'.")]
        [ValidateSet("Raw", "Attachment")]
        [System.String]
        $ReleaseFormat = "Raw",

        [Parameter(Position = 5, Mandatory = $true, HelpMessage = "The name of the domain or alias domain to exclude from quarantine.")]
        [MailcowHelperArgumentCompleter("Domain")]
        [Alias("Domain")]
        [System.String[]]
        $ExcludeDomain,

        [Parameter(Position = 6, Mandatory = $false, HelpMessage = "The sender address to use for notification.")]
        [MailcowHelperArgumentCompleter("Mailbox")]
        [System.Net.Mail.MailAddress]
        $Sender,

        [Parameter(Position = 7, Mandatory = $false, HelpMessage = "The subject of the notification.")]
        [ValidateLength(0, 255)]
        [System.String]
        $Subject,

        [Parameter(Position = 8, Mandatory = $false, HelpMessage = "The address that gets a copy of every notification.")]
        [MailcowHelperArgumentCompleter("Mailbox")]
        [System.Net.Mail.MailAddress]
        $BccNotfication,

        [Parameter(Position = 9, Mandatory = $false, HelpMessage = "The address that gets all notifications instead of the mailbox.")]
        [MailcowHelperArgumentCompleter("Mailbox")]
        [System.Net.Mail.MailAddress]
        $RedirectRecipient,

        [Parameter(Position = 10, Mandatory = $false, HelpMessage = "HTML template of the notification.")]
        [System.String]
        $HtmlTemplate
    )

    # Prepare the base Uri path.
    $UriPath = "edit/quarantine"

    # Prepare the request body.
    $Body = @{
        # Assign all mail addresses to the "items" attribute.
        items = @()
        attr  = @{
            action = "settings"
        }
    }
    if ($PSBoundParameters.ContainsKey('RetentionSize')) {
        $Body.attr.retention_size = $RetentionSize
    }
    if ($PSBoundParameters.ContainsKey('MaxItemSize')) {
        $Body.attr.max_size = $MaxItemSize
    }
    if ($PSBoundParameters.ContainsKey('MaxScore')) {
        $Body.attr.max_score = $MaxScore
    }
    if ($PSBoundParameters.ContainsKey('MaxAge')) {
        $Body.attr.max_age = $MaxAge
    }
    if ($PSBoundParameters.ContainsKey('ReleaseFormat')) {
        $Body.attr.relase_format = $ReleaseFormat.ToLower()
    }
    if ($PSBoundParameters.ContainsKey('ExcludeDomain')) {
        $Body.attr.exclude_domains = $ExcludeDomain
    }
    if ($PSBoundParameters.ContainsKey('Sender')) {
        $Body.attr.sender = $Sender.Address
    }
    if ($PSBoundParameters.ContainsKey('Subject')) {
        $Body.attr.subject = $Subject
    }
    if ($PSBoundParameters.ContainsKey('BccNotfication')) {
        $Body.attr.bcc = $BccNotfication.Address
    }
    if ($PSBoundParameters.ContainsKey('RedirectRecipient')) {
        $Body.attr.redirect = $RedirectRecipient.Address
    }
    if ($PSBoundParameters.ContainsKey('HtmlTemplate')) {
        $Body.attr.html_tmlp = $HtmlTemplate
    }
    if ($PSBoundParameters.ContainsKey('HtmlTemplate')) {
        $Body.attr.html_tmlp = $HtmlTemplate
    }

    if ($PSCmdlet.ShouldProcess("global quarantine settings.", "Update")) {
        Write-MailcowHelperLog -Message "Updating global quarantine settings." -Level Information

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
