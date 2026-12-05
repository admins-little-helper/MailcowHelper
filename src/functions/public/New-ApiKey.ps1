function New-ApiKey {
    <#
    .SYNOPSIS
        Add an API key to the mailcow server.

    .DESCRIPTION
        Add an API key to the mailcow server.

    .EXAMPLE
        New-MHApiKey -Description "For MailCowHelper" -Access Read-Write -AllowFrom "192.168.1.0/24"

        Creates an API key with read-write access allowed from 192.168.1.0/24 network.

    .INPUTS
        Nothing

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/New-ApiKey.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding(SupportsShouldProcess = $true)]
    param(
        [Parameter(Position = 0, Mandatory = $false, HelpMessage = "Description text for the API key.")]
        [ValidateLength(0, 255)]
        [System.String]
        $Description,

        [Parameter(Position = 1, Mandatory = $true, HelpMessage = "The type of access for the API key.")]
        [ValidateSet("Read-Only", "Read-Write")]
        [System.String]
        $Access,

        [Parameter(Position = 2, Mandatory = $false, HelpMessage = "IP network(s) to allow access from in CIDR format.")]
        [System.Net.IPNetwork[]]
        $AllowFrom,

        [Parameter(Position = 3, Mandatory = $false, HelpMessage = "Allow the key from any IP.")]
        [System.Management.Automation.SwitchParameter]
        $SkipIpCheck,

        [Parameter(Position = 4, Mandatory = $false, HelpMessage = "Enable or disable the API key. ")]
        [System.Management.Automation.SwitchParameter]
        $Enable
    )

    # Prepare the base Uri path.
    $UriPath = "add/api-key"

    # Prepare the request body.
    $Body = @{
        description   = $Description
        access        = switch ($Access) {
            "Read-Only" {
                "ro"
                break
            }
            "Read-Write" {
                "rw"
                break
            }
            default {
                # Should not reach this point.
            }
        }
        allow_from    = foreach ($Network in $AllowFrom) { $Network.ToString() }
        skip_ip_check = "0"
        active        = "1"
    }
    if ($PSBoundParameters.ContainsKey("SkipIpCheck")) {
        $Body.skip_ip_check = if ($SkipIpCheck.IsPresent) { "1" } else { "0" }
    }
    if ($PSBoundParameters.ContainsKey("Enable")) {
        $Body.active = if ($Enable.IsPresent) { "1" } else { "0" }
    }

    if ($PSCmdlet.ShouldProcess("API key.", "Add")) {
        Write-MailcowHelperLog -Message "Adding API key." -Level Information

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
