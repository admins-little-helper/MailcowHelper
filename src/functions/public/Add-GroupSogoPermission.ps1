function Add-GroupSogoPermission {
    <#
    .SYNOPSIS
        Adds permission to access a mailbox's calendar or contact folder for a mailcow group.

    .DESCRIPTION
        Adds permission to access a mailbox's calendar or contact folder for a mailcow group.
        Existing permissions entries are kept.

    .PARAMETER Id
        The id of the group for which to add permission.

    .PARAMETER Owner
        The mail address of the mailbox to grant access to.

    .PARAMETER Type
        The item type.
        Allowed values are "Calendar", "Contacts".

    .PARAMETER Folder
        The folder name.

    .PARAMETER Access
        The type of access to grant.
        Allowed values are "Read", "Write".

    .PARAMETER Subscribe
        If specified, the SOGo folders are subscribed for all group members.

    .EXAMPLE
        Add-MHGroupSogoPermission -Id 6 -Owner SharedMailbox@example.com -Rights Read -Subscribe

        Adds read permission to the mailbox 'SharedMailbox@example.com' for the members of the group with ID 6.
        Any pre-existing permission granted for group with id 6 are kept.

    .INPUTS
        System.Int64

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Set-GroupSogoPermission.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Position = 0, Mandatory = $true, ValueFromPipeline = $true, HelpMessage = "The id of the group to update.")]
        [System.Int64[]]
        $Id,

        [Parameter(Position = 1, Mandatory = $true, HelpMessage = "The mail address of the mailbox to grant access to.")]
        [MailcowHelperArgumentCompleter("Mailbox")]
        [Alias("Mailbox")]
        [System.Net.Mail.MailAddress[]]
        $Owner,

        [Parameter(Position = 2, Mandatory = $false, HelpMessage = "SOGo folder type.")]
        [ValidateSet("Calendar", "Contacts")]
        [System.String]
        $Type = "calendar",

        [Parameter(Position = 2, Mandatory = $false, HelpMessage = "SOGo folder id, max. 100 characters.")]
        [ValidateLength(1, 100)]
        [System.String]
        $Folder = "personal",

        [Parameter(Position = 2, Mandatory = $true, HelpMessage = "Access rights to sset on the folder the folder.")]
        [ValidateSet("Read", "Write")]
        [System.String]
        $Access,

        [Parameter(Position = 3, Mandatory = $false, HelpMessage = "Subscribe the mailbox folder for every group member.")]
        [System.Management.Automation.SwitchParameter]
        $Subscribe
    )

    begin {
        # Prepare the base Uri path.
        $UriPath = "edit/mailbox-group"
    }

    process {
        foreach ($IdItem in $Id) {
            # Get the current permissions granted to the specified group.
            $CurrentSogoGrants = (Get-GroupSogoPermission -Id $IdItem -Raw).sogo_grants | Select-Object -Property owner, type, folder, access, subscribe

            # Prepare the request body.
            $Body = @{
                items = $Id
                attr  = @{
                    sogo_grants = @()
                }
            }
            # Add the current sogo_grants to not overwrite them.
            $Body.attr.sogo_grants += $CurrentSogoGrants

            foreach ($OwnerItem in $Owner) {
                # Add any new grants to the list.
                $Body.attr.sogo_grants += @{
                    owner     = $OwnerItem.Address
                    # Convert the string entered to PascalCase format because the API is case sensitive and
                    # expects either exactly 'Calendar' or 'Contatcs'.
                    type      = (Get-Culture).TextInfo.ToTitleCase($Type)
                    folder    = $Folder.ToLower()
                    access    = $Access.ToLower()
                    subscribe = [System.Int16]$Subscribe.IsPresent
                }
            }

            if ($PSCmdlet.ShouldProcess("group SOGo permssion [$Id].", "Add")) {
                Write-MailcowHelperLog -Message "Adding SOGo permission for group [$($Id -join ",")]." -Level Information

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
}
