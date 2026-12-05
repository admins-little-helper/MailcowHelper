function Get-Group {
    <#
    .SYNOPSIS
        Returns information about one or more mailcow groups.

    .DESCRIPTION
        Returns information about one or more mailcow groups.

    .PARAMETER Identity
        The id of the group for which to get information.

    .PARAMETER Domain
        The name of the domain for which to get group information.

    .PARAMETER Raw
        Return the result in raw format as returned by Invoke-WebRequest.

    .EXAMPLE
        Get-MHGroup -Identity 3

        Get information for group with GroupId 3.

    .EXAMPLE
        Get-MHGroup

        Get information for all group.

    .EXAMPLE
        Get-MHGroup -Domain example.com

        Get information for all groups in domain 'example.com'.

    .INPUTS
        System.String[]

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Get-Group.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding(DefaultParameterSetName = "Identity")]
    param(
        [Parameter(ParameterSetName = "Identity", Position = 0, Mandatory = $false, ValueFromPipeline = $true, HelpMessage = "The id of the group to get information for.")]
        [Alias("Group")]
        [System.String[]]
        $Identity = "All",

        [Parameter(ParameterSetName = "Domain", Position = 0, Mandatory = $true, HelpMessage = "The name of the domain for which to get group information.")]
        [MailcowHelperArgumentCompleter("Domain")]
        [System.String[]]
        $Domain,

        [Parameter(Position = 1, Mandatory = $false, HelpMessage = "Return the result in raw format as returned by Invoke-WebRequest.")]
        [System.Management.Automation.SwitchParameter]
        $Raw
    )

    begin {
        # Prepare the base Uri path.
        $UriPath = "get/mailbox-group/"
    }

    process {
        switch ($PSCmdlet.ParameterSetName) {
            "Domain" {
                foreach ($DomainItem in $Domain) {
                    # Call function recursively with the identity parameter specifing 'all/<domain.tld>' as identity.
                    Get-Group -Identity "all/$DomainItem" -Raw:$Raw.IsPresent
                }
                break
            }
            default {
                foreach ($IdentityItem in $Identity) {
                    if ($IdentityItem -eq "all" -or $IdentityItem -match "^([Aa]ll)$|^([Aa]ll\/[A-Za-z0-9.-]*)$" -or $IdentityItem -as [System.Int32]) {
                        # Build full Uri.
                        $RequestUriPath = $UriPath + "$($IdentityItem.ToLower())"

                        # Execute the API call.
                        $Result = Invoke-MailcowApiRequest -UriPath $RequestUriPath

                        if ($Result -and $Result.Count -gt 0) {
                            # Return result.
                            if ($Raw.IsPresent) {
                                # Return the result in raw format.
                                $Result
                            }
                            else {
                                # Prepare the result in a custom format.
                                $ConvertedResult = foreach ($Item in $Result) {
                                    $ConvertedItem = [PSCustomObject]@{
                                        Id                     = $Item.id
                                        Domain                 = $Item.domain
                                        Name                   = $Item.name
                                        Description            = $Item.description
                                        Address                = $Item.address
                                        AllowMemberSendAsGroup = [System.Boolean][System.Int32]$Item.sender_allowed
                                        SogoVisible            = [System.Boolean][System.Int32]$Item.sogo_visible
                                        Internal               = [System.Boolean][System.Int32]$Item.internal
                                        TemplateId             = $Item.template_id
                                        Template               = $Item.template
                                        Priority               = $Item.priority
                                        IdpRef                 = $Item.idp_ref
                                        Members                = $Item.members
                                        SendAs                 = $Item.send_as
                                        ImapGrants             = $Item.imap_grants
                                        SogoGrants             = $Item.sogo_grants
                                        Active                 = [System.Boolean][System.Int32]$Item.active
                                        WhenCreated            = if ($Item.created) { (Get-Date -Date $Item.created) }
                                        WhenModified           = if ($Item.modified) { (Get-Date -Date $Item.modified) }
                                        CanEdit                = [System.Boolean][System.Int32]$Item.can_edit
                                    }
                                    $ConvertedItem.PSObject.TypeNames.Insert(0, "MHGroup")
                                    $ConvertedItem
                                }
                                # Return the result in custom format.
                                $ConvertedResult
                            }
                        }
                        else {
                            Write-MailcowHelperLog -Message "No results returned for the specified input parameters." -Level Warning
                        }
                    }
                    else {
                        Write-Warning "Input value is not a valid value. Either specify an ID for parameter 'Identity' or a domain name for parameter 'Domain'."
                    }
                }
            }
        }
    }
}
