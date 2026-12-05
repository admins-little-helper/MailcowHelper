function Get-GroupMemberShip {
    <#
    .SYNOPSIS
        Returns information groups of which the specified user is a member of.

    .DESCRIPTION
        Returns information groups of which the specified user is a member of.

    .PARAMETER Identity
        The mail address of the mailbox for which to get group membership information.

    .PARAMETER Raw
        Return the result in raw format as returned by Invoke-WebRequest.

    .EXAMPLE
        Get-MHGroupMemberShip -Identity user1@example.com

        Get the groups of which user "user1@example.com" is member of.

    .INPUTS
        System.Net.Mail.MailAddress[]

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Get-GroupMemberShip.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding()]
    param(
        [Parameter(Position = 0, Mandatory = $false, ValueFromPipeline = $true, HelpMessage = "The mail address of the mailbox for which to get group membership information.")]
        [MailcowHelperArgumentCompleter("Mailbox")]
        [Alias("Mailbox")]
        [System.Net.Mail.MailAddress[]]
        $Identity,

        [Parameter(Position = 1, Mandatory = $false, HelpMessage = "Return the result in raw format as returned by Invoke-WebRequest.")]
        [System.Management.Automation.SwitchParameter]
        $Raw
    )

    begin {
        # Prepare the base Uri path.
        $UriPath = "get/mailbox-group/member/"

        if ([System.String]::IsNullOrEmpty($Identity)) {
            # In case no specific mailbox name/mail address was given, use "All".
            $RequestedIdentity = "All"
        }
        else {
            # Set the requsted identity to all mail addresses (String value) specified by parameter "Identity".
            $RequestedIdentity = foreach ($IdentityItem in $Identity) {
                $IdentityItem.Address
            }
        }
    }

    process {
        foreach ($IdentityItem in $RequestedIdentity) {
            # Build full Uri.
            $RequestUriPath = $UriPath + [System.Web.HttpUtility]::UrlEncode($IdentityItem.ToLower())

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
                    $ConvertedResult = foreach ($Item in $Result.groups) {
                        $ConvertedItem = [PSCustomObject]@{
                            Id                = $Item.id
                            Domain            = $Item.domain
                            Name              = $Item.name
                            Address           = [System.Net.Mail.MailAddress]$Item.address
                            AllowMemberSendAs = [System.Boolean][System.Int32]$Item.sender_allowed
                            Active            = [System.Boolean][System.Int32]$Item.active
                            Priority          = [System.Int32]$Item.priority
                            TemplateName      = $Item.template
                            GroupSource       = $Item.source
                        }
                        $ConvertedItem.PSObject.TypeNames.Insert(0, "MHGroupMemberShip")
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
    }
}
