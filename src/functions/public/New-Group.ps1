function New-Group {
    <#
    .SYNOPSIS
        Add one or more groups.

    .DESCRIPTION
        Add one or more groups.

    .PARAMETER Domain
        The name of the domain in which to create the group.

    .PARAMETER Name
        The name (unique per domain) of the new group.

    .PARAMETER Description
        A description for the new group.

    .PARAMETER MailAddress
        Full group email address.
        If omitted, no mail address is assigned to the group.

    .PARAMETER Member
        The mail address of users to add as member to the new group.

    .PARAMETER GrantSendAsFor
        Addresses (mailbox or alias) or domain the group members are allowed to send as.

    .PARAMETER AllowMemberSendAsGroup
        If specified, members are allowed to send as the group address.

    .PARAMETER SogoVisible
        If specified, show the group address as SOGo identity (requires AllowSendAs).

    .PARAMETER Internal
        If specified, only accept mail from senders of the group's domain.

    .PARAMETER TemplateId
        The mailbox template id to use.

    .PARAMETER Priority
        The group priority. Highest priority wins if a mailbox is in several groups with a template.

    .PARAMETER Disable
        If specified, create the group in disabled state.

    .EXAMPLE
        New-MHGroup -Domain example.com -Name "DistributionGroup1" -Description "Internal mail enabled group" -MailAddress DistributionGroup1@example.com -Member user1@example.com, user2@example.com -AllowMemberSendAsGroup -Internal

        This creates a group named 'DistributionGroup1' with two members. The group has a mail address that is reachable only internal (within the same domain).
        Members of the group are allowed to send as the group.

    .EXAMPLE
        New-MHGroup -Domain example.com -Name "Allow to send as user3" -Description "Security Group for SendAs permission" -Member user1@example.com, user2@example.com -GrantSendAsFor user3@example.com

        This creates a group that has no mail address but it allows the group members (user1 and user2) to send as user3@example.com.

    .INPUTS
        Nothing

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/New-Group.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Position = 0, Mandatory = $true, HelpMessage = "The name of the domain in which to create the group.")]
        [MailcowHelperArgumentCompleter("Domain")]
        [System.String]
        $Domain,

        [Parameter(Position = 1, Mandatory = $true, HelpMessage = "The name (unique per domain) of the new group.")]
        [ValidateLength(1, 100)]
        [System.String]
        $Name,

        [Parameter(Position = 2, Mandatory = $false, HelpMessage = "A description for the new group.")]
        [ValidateLength(1, 255)]
        [System.String]
        $Description,

        [Parameter(Position = 3, Mandatory = $false, HelpMessage = "Full group address.")]
        [System.Net.Mail.MailAddress]
        $MailAddress,

        [Parameter(Position = 4, Mandatory = $false, HelpMessage = "The mail address of users to add as member to the new group.")]
        [MailcowHelperArgumentCompleter("Mailbox")]
        [Alias("Mailbox", "PrimaryAddress", "SmtpAddress")]
        [System.Net.Mail.MailAddress[]]
        $Member,

        [Parameter(Position = 5, Mandatory = $false, HelpMessage = "Addresses (mailbox or alias) or @domain the members may send as.")]
        [MailcowHelperArgumentCompleter($("Alias", "Domain", "Mailbox"))]
        [System.String[]]
        $GrantSendAsFor,

        [Parameter(Position = 6, Mandatory = $false, HelpMessage = "Members are allowed to send as the group address.")]
        [System.Management.Automation.SwitchParameter]
        $AllowMemberSendAsGroup,

        [Parameter(Position = 7, Mandatory = $false, HelpMessage = "Show the group address as SOGo identity (requires AllowSendAs).")]
        [System.Management.Automation.SwitchParameter]
        $SogoVisible,

        [Parameter(Position = 8, Mandatory = $false, HelpMessage = "Only accept mail from senders of the group's domain.")]
        [System.Management.Automation.SwitchParameter]
        $Internal,

        [Parameter(Position = 9, Mandatory = $false, HelpMessage = "The mailbox template id to use.")]
        [System.Int32]
        $TemplateId,

        [Parameter(Position = 10, Mandatory = $false, HelpMessage = "The group priority. Highest priority wins if a mailbox is in several groups with a template.")]
        [System.Int32]
        $Priority,

        [Parameter(Position = 11, Mandatory = $false, HelpMessage = "Create group in disabled state.")]
        [System.Management.Automation.SwitchParameter]
        $Disable
    )

    # Prepare the RequestUri path.
    $RequestUriPath = "add/mailbox-group"

    # Prepare the request body.
    $Body = @{
        domain = $Domain
        name   = $Name
    }

    if ($PSBoundParameters.ContainsKey("Description")) {
        if (-not [System.String]::IsNullOrEmpty($Description)) {
            $Body.description = $Description.Trim()
        }
    }
    if ($PSBoundParameters.ContainsKey("MailAddress")) {
        $Body.address = $MailAddress.Address
    }
    if ($PSBoundParameters.ContainsKey("Member")) {
        $Body.members = foreach ($MemberItem in $Member) { $MemberItem.Address }
    }
    if ($PSBoundParameters.ContainsKey("GrantSendAsFor")) {
        $Body.send_as = foreach ($GrantSendAsForItem in $GrantSendAsFor) { $GrantSendAsForItem.Address }
    }
    if ($PSBoundParameters.ContainsKey("AllowMemberSendAsGroup")) {
        $Body.sender_allowed = $AllowMemberSendAsGroup.IsPresent
    }
    if ($PSBoundParameters.ContainsKey("SogoVisible")) {
        $Body.sogo_visible = $SogoVisible.IsPresent
    }
    if ($PSBoundParameters.ContainsKey("Internal")) {
        $Body.internal = $Internal.IsPresent
    }
    if ($PSBoundParameters.ContainsKey("TemplateId")) {
        $Body.template_id = $TemplateId
    }
    if ($PSBoundParameters.ContainsKey("Priority")) {
        $Body.priority = $Priority
    }
    if ($PSBoundParameters.ContainsKey("Disable")) {
        $Body.active = $(-not $Disable.IsPresent)
    }

    if ($PSCmdlet.ShouldProcess("group [$Name].", "Add")) {
        Write-MailcowHelperLog -Message "Adding group [$Name]." -Level Information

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
