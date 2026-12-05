function Rename-Mailbox {
    <#
    .SYNOPSIS
        Rename the local part of a mailbox's mail address (the part before the @).

    .DESCRIPTION
        Rename the local part of a mailbox's mail address (the part before the @).

    .PARAMETER Identity
        The mail address of the mailbox to rename.

    .PARAMETER NewName
        The local part of the of the username (the part before the @).

    .PARAMETER CreateAlias
        Create an alias from the old to the new address.

    .EXAMPLE
        Rename-MHMailbox -Identity "user1@example.com" -NewName "user2"

        Renames the mailbox of user1@example.com to user2@example.com

    .EXAMPLE
        Rename-MHMailbox -Identity "user1@example.com" -NewName "user2" -CreateAlias

        Renames the mailbox of user1@example.com to user2@example.com and creates an alias with "user1@example.com" for the new mailbox name.

    .INPUTS
        System.Net.Mail.MailAddress[]

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Rename-Mailbox.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Position = 0, Mandatory = $true, ValueFromPipeline = $true, HelpMessage = "The mail address of the mailbox to rename.")]
        [MailcowHelperArgumentCompleter("Mailbox")]
        [Alias("Mailbox")]
        [System.Net.Mail.MailAddress[]]
        $Identity,

        [Parameter(Position = 1, Mandatory = $false, HelpMessage = "The local part of the of the username (the part before the @).")]
        [System.String]
        $NewName,

        [Parameter(Position = 2, Mandatory = $false, HelpMessage = "Create an alias from the old to the new address.")]
        [System.Management.Automation.SwitchParameter]
        $CreateAlias
    )

    begin {
        # Prepare the base Uri path.
        $UriPath = "edit/rename-mbox"
    }

    process {
        # Prepare the RequestUri path.
        $RequestUriPath = $UriPath

        # Prepare the request body.
        $Body = @{
            # Assign all mail addresses to the "items" attribute.
            items = @()
            attr  = @{
                domain         = $Identity.Host
                old_local_part = $Identity.User
                new_local_part = $Name
            }
        }
        if ($PSBoundParameters.ContainsKey("CreateAlias")) {
            if ($CreateAlias.IsPresent) {
                Write-MailcowHelperLog -Message "Creating alias for new name.."
                $Body.attr.create_alias = 1
            }
        }

        if ($PSCmdlet.ShouldProcess("mailbox [$($Identity.Address)]", "Rename")) {
            Write-MailcowHelperLog -Message "[$($Identity.Address))] Rename mailbox ." -Level Information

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
