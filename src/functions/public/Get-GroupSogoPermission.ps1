function Get-GroupSogoPermission {
    <#
    .SYNOPSIS
        Returns information about SOGo permissions set for one or more mailcow groups.

    .DESCRIPTION
        Returns information about SOGo permissions set for one or more mailcow groups.

    .PARAMETER Identity
        The id of the group for which to get SOGo permission information.

    .PARAMETER Domain
        The name of the domain for which to get group SOGo permission information.

    .PARAMETER Raw
        Return the result in raw format as returned by Invoke-WebRequest.

    .EXAMPLE
        Get-MHGroupSogoPermission -Identity 3

        Get SOGo permission set for group with GroupId 3.

    .EXAMPLE
        Get-MHGroupSogoPermission

        Get SOGo permission set for all group.

    .EXAMPLE
        Get-MHGroupSogoPermission -Domain example.com

        Get SOGo permission set for all groups in domain 'example.com'.

    .INPUTS
        System.String[]

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Get-GroupSogoPermission.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding(DefaultParameterSetName = "Identity")]
    param(
        [Parameter(ParameterSetName = "Identity", Position = 0, Mandatory = $false, ValueFromPipeline = $true, HelpMessage = "The id of the group for which to get SOGo permission information.")]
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
        $AllGroups = @()

        switch ($PSCmdlet.ParameterSetName) {
            "Domain" {
                $AllGroups = foreach ($DomainItem in $Domain) {
                    # Call Get-Group with the identity parameter specifing 'all/<domain.tld>' as identity to get all groups for that domain.
                    # Use parameter "-Raw" to get the raw result including the SOGo permissions. That will be processed later to the custom format.
                    $AllDomainGroups = Get-Group -Identity "all/$DomainItem" -Raw:$true
                    $AllDomainGroups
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
                            $AllGroups = $Result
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

        # Return result.
        if ($Raw.IsPresent) {
            # Return the result in raw format.
            $AllGroups
        }
        else {
            # Prepare the result in a custom format.
            $ConvertedResult = foreach ($Item in $AllGroups) {
                foreach ($SogoPermissionItem in $Item.Sogo_grants) {
                    $ConvertedItem = [PSCustomObject]@{
                        GroupId   = $Item.id
                        Domain    = $Item.domain
                        Name      = $Item.name
                        Address   = $Item.address
                        Owner     = $SogoPermissionItem.owner
                        Type      = $SogoPermissionItem.type
                        Folder    = $SogoPermissionItem.folder
                        Access    = $SogoPermissionItem.access
                        State     = $SogoPermissionItem.state
                        LastError = $SogoPermissionItem.last_error
                        Subscribe = [System.Boolean][System.Int32]$SogoPermissionItem.subscribe
                    }
                    $ConvertedItem.PSObject.TypeNames.Insert(0, "MHGroupSogoPermission")
                    $ConvertedItem
                }
            }
            # Return the result in custom format.
            $ConvertedResult
        }
    }
}
