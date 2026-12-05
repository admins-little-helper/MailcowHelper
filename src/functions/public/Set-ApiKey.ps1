function Set-ApiKey {
    <#
    .SYNOPSIS
        Updates an Api key.

    .DESCRIPTION
        Updates an Api key.

    .PARAMETER Id
        The Api key id.

    .PARAMETER Description
        Description text for the API key.

    .PARAMETER Access
        The type of access for the API key.
        Allowed values are "Read-Only" and "Read-Write".

    .PARAMETER AllowFrom
        IP network(s) to allow access from in CIDR format.

    .PARAMETER SkipIpCheck
        Allow the key from any IP.

    .PARAMETER Enable
        Enable or disable the API key.

    .PARAMETER RegenerateKey
        Regenerates the API key.

    .EXAMPLE
        Set-MHApiKey -Id 3 -RegenerateKey

        Regenerate the API key for API key with ID 3.

    .EXAMPLE
        Set-MHApiKey -Id 5 -Description "Used by MailcowHelper"

        Sets the description for API key with ID 5.

    .EXAMPLE
        Get-MHApiKey | Set-MHApiKey -AllowFrom 192.168.1.0/24 -SkipIpCheck:$false

        Sets all existing API keys to allow usage only from network 192.168.1.0/24.

    .INPUTS
        System.String

    .OUTPUTS
        PSCustomObject

    .NOTES
        Author:     Dieter Koch
        Email:      diko@admins-little-helper.de

    .LINK
        https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Set-ApiKey.md
    #>

    [OutputType([PSCustomObject])]
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = "High")]
    param(
        [Parameter(Position = 0, Mandatory = $true, ValueFromPipeline = $true, HelpMessage = "The Api key id.")]
        [Alias("ApiKeyId")]
        [System.Int32[]]
        $Id,

        [Parameter(Position = 1, Mandatory = $false, HelpMessage = "Description text for the API key.")]
        [ValidateLength(0, 255)]
        [System.String]
        $Description,

        [Parameter(Position = 2, Mandatory = $false, HelpMessage = "The type of access for the API key.")]
        [ValidateSet("Read-Only", "Read-Write")]
        [System.String]
        $Access,

        [Parameter(Position = 3, Mandatory = $false, HelpMessage = "IP network(s) to allow access from in CIDR format.")]
        [System.Net.IPNetwork[]]
        $AllowFrom,

        [Parameter(Position = 4, Mandatory = $false, HelpMessage = "Allow the key from any IP.")]
        [System.Management.Automation.SwitchParameter]
        $SkipIpCheck,

        [Parameter(Position = 5, Mandatory = $false, HelpMessage = "Enable or disable the API key.")]
        [System.Management.Automation.SwitchParameter]
        $Enable,

        [Parameter(Position = 6, Mandatory = $false, HelpMessage = "Regenerates the API key.")]
        [System.Management.Automation.SwitchParameter]
        $RegenerateKey
    )

    begin {
        # Prepare the base Uri path.
        $UriPath = "edit/api-key"
    }

    process {
        foreach ($IdItem in $Id) {
            # Prepare the request body.
            $Body = @{
                # Assign all mail addresses to the "items" attribute.
                items = $IdItem
                attr  = @{}
            }
            if ($PSBoundParameters.ContainsKey("Description")) {
                $Body.attr.description = $Description
            }
            if ($PSBoundParameters.ContainsKey("Access")) {
                $Body.attr.access = switch ($Access) {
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
            }
            if ($PSBoundParameters.ContainsKey("AllowFrom")) {
                $Body.attr.allow_from = foreach ($Network in $AllowFrom) { $Network.ToString() }
            }
            if ($PSBoundParameters.ContainsKey("SkipIpCheck")) {
                $Body.attr.skip_ip_check = if ($SkipIpCheck.IsPresent) { "1" } else { "0" }
            }
            if ($PSBoundParameters.ContainsKey("Enable")) {
                $Body.attr.active = if ($Enable.IsPresent) { "1" } else { "0" }
            }
            if ($PSBoundParameters.ContainsKey("RegenerateKey")) {
                $Body.attr.regen_key = if ($RegenerateKey.IsPresent) { "1" } else { "0" }
            }

            if ($PSCmdlet.ShouldProcess("mailcow admin user account [$Identity].", "Update")) {
                Write-MailcowHelperLog -Message "Updating admin user account [$Identity]." -Level Information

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
