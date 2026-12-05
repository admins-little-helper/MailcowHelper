function Set-Group {
    <#
    .SYNOPSIS
        Update one or more groups.

    .DESCRIPTION
        Update one or more groups.

    .PARAMETER Id
        The id of the group to update.

    .PARAMETER Name
        The name (unique per domain) of the new group.

    .PARAMETER Description
        A description for the new group.

    .PARAMETER MailAddress
        Full group email address.
        If omitted, no mail address is assigned to the group.

    .PARAMETER Member
        The mail address of users to add as member to the new group.

    .PARAMETER AddMember
        The mail address of users to add as member to the group.

    .PARAMETER RemoveMember
        The mail address of users to remove as member from the group.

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

    .PARAMETER ReapplyTemplate
        Apply the effective templates to all members again.

    .EXAMPLE
        Set-MHGroup -Id 10 -Description "Internal mail enabled group"

        This changes the description for group with id 10.

    .INPUTS
        Nothing

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Set-Group.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Position = 0, Mandatory = $true, ValueFromPipeline = $true, HelpMessage = "The id of the group to update.")]
        [System.Int64[]]
        $Id,

        [Parameter(Position = 1, Mandatory = $false, HelpMessage = "The new name (unique per domain) of the group.")]
        [ValidateLength(1, 100)]
        [System.String]
        $Name,

        [Parameter(Position = 2, Mandatory = $false, HelpMessage = "A new description for the group.")]
        [ValidateLength(1, 255)]
        [System.String]
        $Description,

        [Parameter(Position = 3, Mandatory = $false, HelpMessage = "New full group address.")]
        [System.Net.Mail.MailAddress]
        $MailAddress,

        [Parameter(Position = 4, Mandatory = $false, HelpMessage = "The mail address of users to set as member of the group.")]
        [MailcowHelperArgumentCompleter("Mailbox")]
        [System.Net.Mail.MailAddress[]]
        $Member,

        [Parameter(Position = 5, Mandatory = $false, HelpMessage = "The mail address of users to add as member to the group.")]
        [MailcowHelperArgumentCompleter("Mailbox")]
        [System.Net.Mail.MailAddress[]]
        $AddMember,

        [Parameter(Position = 6, Mandatory = $false, HelpMessage = "The mail address of users to remove as member from the group.")]
        [MailcowHelperArgumentCompleter("Mailbox")]
        [System.Net.Mail.MailAddress[]]
        $RemoveMember,

        [Parameter(Position = 7, Mandatory = $false, HelpMessage = "Addresses (mailbox or alias) or @domain the members may send as.")]
        [MailcowHelperArgumentCompleter($("Alias", "Domain", "Mailbox"))]
        [System.String[]]
        $GrantSendAsFor,

        [Parameter(Position = 8, Mandatory = $false, HelpMessage = "Members are allowed to send as the group address.")]
        [System.Management.Automation.SwitchParameter]
        $AllowMemberSendAsGroup,

        [Parameter(Position = 9, Mandatory = $false, HelpMessage = "Show the group address as SOGo identity (requires AllowSendAs).")]
        [System.Management.Automation.SwitchParameter]
        $SogoVisible,

        [Parameter(Position = 10, Mandatory = $false, HelpMessage = "Only accept mail from senders of the group's domain.")]
        [System.Management.Automation.SwitchParameter]
        $Internal,

        [Parameter(Position = 11, Mandatory = $false, HelpMessage = "The mailbox template id to use.")]
        [System.Int32]
        $TemplateId,

        [Parameter(Position = 12, Mandatory = $false, HelpMessage = "The group priority. Highest priority wins if a mailbox is in several groups with a template.")]
        [System.Int32]
        $Priority,

        [Parameter(Position = 13, Mandatory = $false, HelpMessage = "Set group to disabled state.")]
        [System.Management.Automation.SwitchParameter]
        $Disable,

        [Parameter(Position = 14, Mandatory = $false, HelpMessage = "Apply the effective templates to all members again.")]
        [System.Management.Automation.SwitchParameter]
        $ReapplyTemplate
    )

    begin {
        # Prepare the base Uri path.
        $UriPath = "edit/mailbox-group"
    }

    process {
        # Prepare the RequestUri path.
        $RequestUriPath = $UriPath

        # Prepare the request body.
        $Body = @{
            items = $Id
            attr  = @{}
        }

        if ($PSBoundParameters.ContainsKey("Description")) {
            if (-not [System.String]::IsNullOrEmpty($Description)) {
                $Body.attr.description = $Description.Trim()
            }
        }
        if ($PSBoundParameters.ContainsKey("MailAddress")) {
            $Body.attr.address = $MailAddress.Address
        }
        if ($PSBoundParameters.ContainsKey("Member")) {
            $Body.attr.members = foreach ($MemberItem in $Member) { $MemberItem.Address }
        }
        if ($PSBoundParameters.ContainsKey("AddMember")) {
            $Body.attr.add_members = foreach ($AddMemberItem in $AddMember) { $AddMemberItem.Address }
        }
        if ($PSBoundParameters.ContainsKey("RemoveMember")) {
            $Body.attr.remove_members = foreach ($RemoveMemberItem in $RemoveMember) { $RemoveMemberItem.Address }
        }
        if ($PSBoundParameters.ContainsKey("GrantSendAsFor")) {
            $Body.attr.send_as = foreach ($GrantSendAsForItem in $GrantSendAsFor) { $GrantSendAsForItem.Address }
        }
        if ($PSBoundParameters.ContainsKey("AllowMemberSendAsGroup")) {
            $Body.attr.sender_allowed = $AllowMemberSendAsGroup.IsPresent
        }
        if ($PSBoundParameters.ContainsKey("SogoVisible")) {
            $Body.attr.sogo_visible = $SogoVisible.IsPresent
        }
        if ($PSBoundParameters.ContainsKey("Internal")) {
            $Body.attr.internal = $Internal.IsPresent
        }
        if ($PSBoundParameters.ContainsKey("TemplateId")) {
            $Body.attr.template_id = $TemplateId
        }
        if ($PSBoundParameters.ContainsKey("Priority")) {
            $Body.attr.priority = $Priority
        }
        if ($PSBoundParameters.ContainsKey("Disable")) {
            $Body.attr.active = $(-not $Disable.IsPresent)
        }
        if ($PSBoundParameters.ContainsKey("ReapplyTemplate")) {
            $Body.attr.reapply_template = $(-not $ReapplyTemplate.IsPresent)
        }

        if ($PSCmdlet.ShouldProcess("group [$Id].", "Update")) {
            Write-MailcowHelperLog -Message "Updating group [$($Id -join ",")]." -Level Information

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
