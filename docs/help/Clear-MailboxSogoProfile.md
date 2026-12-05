---
external help file: MailcowHelper-help.xml
Module Name: MailcowHelper
online version: https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Clear-MailboxSogoProfile.md
schema: 2.0.0
---

# Clear-MHMailboxSogoProfile

## SYNOPSIS
Deletes the SOGo data of a mailbox (profile, settings, calendars and address books).

## SYNTAX

```
Clear-MHMailboxSogoProfile [[-Identity] <MailAddress[]>] [-ProgressAction <ActionPreference>] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Deletes the SOGo data of a mailbox (profile, settings, calendars and address books).

## EXAMPLES

### EXAMPLE 1
```
Clear-MHMailboxSogoProfile -Identity "user1@example.com"
```

Deletes the SOGo data of the mailbox of user "user1".

### EXAMPLE 2
```
(Get-MHMailbox | Where-Object {$_.LastSogoLogin -lt ((Get-Date).AddDays(-90))}).Username | Clear-MHMailboxSogoProfile
```

Deletes the SOGo data of all mailboxes that have not logged in to SOGo for at least 90 days.

## PARAMETERS

### -Identity
The mail address for to delete the SOGo profile and data.

```yaml
Type: MailAddress[]
Parameter Sets: (All)
Aliases: Mailbox

Required: False
Position: 1
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -ProgressAction
{{ Fill ProgressAction Description }}

```yaml
Type: ActionPreference
Parameter Sets: (All)
Aliases: proga

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Confirm
Prompts you for confirmation before running the cmdlet.

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: cf

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -WhatIf
Shows what would happen if the cmdlet runs.
The cmdlet is not run.

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: wi

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### CommonParameters
This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable, -InformationAction, -InformationVariable, -OutVariable, -OutBuffer, -PipelineVariable, -Verbose, -WarningAction, and -WarningVariable. For more information, see [about_CommonParameters](http://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

### System.Net.Mail.MailAddress
## OUTPUTS

### PSCustomObject
## NOTES
Author:     Dieter Koch
Email:      diko@admins-little-helper.de

## RELATED LINKS

[https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Clear-MailboxSogoProfile.md](https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Clear-MailboxSogoProfile.md)

