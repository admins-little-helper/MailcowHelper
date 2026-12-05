# Release Notes

## Table of Contents

- [Release Notes](#release-notes)
  - [Table of Contents](#table-of-contents)
  - [Version 1.5.0 (2026-12-05)](#version-150-2026-12-05)
  - [Version 1.4.2 (2026-05-31)](#version-142-2026-05-31)
  - [Version 1.4.1 (2026-05-19)](#version-141-2026-05-19)
  - [Version 1.4.0 (2026-04-24)](#version-140-2026-04-24)
  - [Version 1.3.1 (2026-04-12)](#version-131-2026-04-12)
  - [Version 1.3.0 (2026-04-09)](#version-130-2026-04-09)
  - [Version 1.2.1 (2026-04-02)](#version-121-2026-04-02)
  - [Version 1.2.0 (2026-04-02)](#version-120-2026-04-02)
  - [Version 1.1.1 (2026-03-07)](#version-111-2026-03-07)
  - [Version 1.1.0 (2026-02-18)](#version-110-2026-02-18)
  - [Version 1.0.2 (2026-02-17)](#version-102-2026-02-17)
  - [Version 1.0.1 (2026-02-17)](#version-101-2026-02-17)
  - [Version 1.0.0 (2026-02-16)](#version-100-2026-02-16)

See [README](README.md) for general information.

## Version 1.5.0 (2026-12-05)

Version 1.5.0 of the module mainly covers the changes implemented in the mailcow REST API introduced with update 2026-11.

- Features
  - New functions:
    - Add-MHGroupImapPermission
    - Add-MHGroupSogoPermission
    - Clear-MHMailboxLoginHistory
    - Clear-MHMailboxSogoProfile
    - Get-MHApiKey
    - Get-MHGlobalFilterPreset
    - Get-MHGroup
    - Get-MHGroupImapPermission
    - Get-MHGroupMemberShip
    - Get-MHGroupSogoPermission
    - Get-MHIdentityLink 
    - Get-MHIdentityProviderSyncStatus
    - Get-MHMailboxAntiSpamPolicy
    - Get-MHRspamdAction
    - Get-MHSyncJobOption
    - Get-MHSyncJobSetting
    - Get-MHSyncJobSource
    - Import-MHDkimKey
    - Invoke-MHIdentityProviderSync
    - Invoke-MHQuarantineItemAction
    - Invoke-MHSyncJob
    - Invoke-MHSyncJobTokenRefresh
    - New-MHApiKey
    - New-MHGroup
    - New-MHMailboxAntiSpamPolicy
    - New-MHSyncJobSource
    - Remove-MHApiKey
    - Remove-MHGroup
    - Remove-MHGroupImapPermission
    - Remove-MHGroupSogoPermission
    - Remove-MHIdentityProviderConfig
    - Remove-MHMailboxAntiSpamPolicy
    - Remove-MHSyncJobSource
    - Rename-MHIdentityLink
    - Rename-MHMailbox
    - Set-MHApiKey
    - Set-MHGlobalQuarantineSetting
    - Set-MHGroup
    - Set-MHGroupImapPermission
    - Set-MHGroupSogoPermission
    - Set-MHSyncJobSetting
    - Set-MHSyncJobSource
    - Test-MHMHIdentityProvider
    - Update-MHFail2BanUrl
  - Updated functions
    - Get-MHIdentityProvider
    - Get-MHLog
    - Get-MHMailbox
    - Get-MHMailboxLastLogin
    - Get-MHStatus
    - Get-MHSyncJob
    - New-MHSyncJob
    - Set-MHSyncJob

- Fix
  - Some minor fixes.

## Version 1.4.2 (2026-05-31)

- Fix:
  - Get-MHMailbox: Fixed active state data value.
  - Get-MHMailbox: Fixed incorrect date/time for last login values.

## Version 1.4.1 (2026-05-19)

- Fix:
  - Get-MHLog: Fixed issue in showing correct DateTime value in output for Rspamd-History log.

## Version 1.4.0 (2026-04-24)

- Features
  - Get-MHLog: Added log types Cron, Rspamd-Stats, Sasl and UI.

## Version 1.3.1 (2026-04-12)

- Fix:
  - Get-MHFail2BanConfig: Fixed output to also show PermanentBans and ActiveBans. Also improved the output of Whitelist and BlackList IP address lists.

## Version 1.3.0 (2026-04-09)

- Fix:
  - Set-MHMailboxSpamScore: Corrected datatype for 'SpamScoreLow' and 'SpamScoreHigh' paramters from Integer to Single.
  - Set-MHFail2BanConfig: Fixed setting max_ban_time to a correct value.
  - Get-MHLog: Fixed color for netfilter 'crit' log records.

- Feature:
  - Allow debug output of JSON body of a web request by setting the variable '$MailcowDebug' to $true.
  - Get-MHBanList: Added attribute 'PermantBan' to the list of banned IPs to see which IPs have been banned permanently versus dynamically/temporarily.

## Version 1.2.1 (2026-04-02)

- Fix: Sort order of Get-MHLog is now really as intended.

## Version 1.2.0 (2026-04-02)

- Features
  - Get-MHLog: Changed default sort order of log output to ascending by DateTime.
  - Get-MHLog: Added parameter 'SortDescending' to allow specifying the sort order.
  - Get-MHLog: Showing log priority in color based on priority for Dovecot, Netfilter, Postfix and Sogo log output.

## Version 1.1.1 (2026-03-07)

- Fixes
  - Fixed Set-MHFail2BanConfig: Changes were not set.
  - Added missing confirm option for several Remove-* functions.
  - Removed table column "DomainHName" from default output in 'Get-MHDomain'.
  - Added missing parameter to set a relay host in 'Set-MHDomain'.

## Version 1.1.0 (2026-02-18)

- Fixes
  -  New-MHAlias: Corrected variable name.

- Features
  - New-/Set-MHAlias: Added parameter "AllowSendAs".

## Version 1.0.2 (2026-02-17)

Cosmetic version number increase because ProjectUri and ReleaseUri was added for publishing the module to PowerShellGallery.

## Version 1.0.1 (2026-02-17)

Bugfixes.

- Import-Module failed on Linux due to wrong case in path for format files.
- Fixed ArgumentCompleter.
- Minor fixes.

## Version 1.0.0 (2026-02-16)

This is the initial release of this PowerShell module.

[↑ back to top](#table-of-contents)
