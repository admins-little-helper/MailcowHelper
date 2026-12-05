---
external help file: MailcowHelper-help.xml
Module Name: MailcowHelper
online version: https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Get-MailboxAntiSpamPolicy.md
schema: 2.0.0
---

# Get-MHMailboxAntiSpamPolicy

## SYNOPSIS
Get blacklist or whitelist policies for a mailbox.

## SYNTAX

```
Get-MHMailboxAntiSpamPolicy [[-Identity] <MailAddress[]>] [-ListType] <String> [-Raw]
 [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Get blacklist or whitelist policies for a mailbox.

## EXAMPLES

### EXAMPLE 1
```
Get-MHMailboxAntiSpamPolicy -Identity user1@example.com -ListType Whitelist
```

Returns whitelist policies for user1@example.com

### EXAMPLE 2
```
Get-MHMailboxAntiSpamPolicy -ListType Blacklist
```

Returns blacklits policies for all mailboxes.

## PARAMETERS

### -Identity
The mail address of the mailbox for which to get information.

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

### -ListType
Either blacklist or whitelist.
Allowed values are: "Blacklist", "Whitelist"

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: True
Position: 2
Default value: None
Accept pipeline input: False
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

### -Raw
Return the result in raw format as returned by Invoke-WebRequest.

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: 3
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### CommonParameters
This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable, -InformationAction, -InformationVariable, -OutVariable, -OutBuffer, -PipelineVariable, -Verbose, -WarningAction, and -WarningVariable. For more information, see [about_CommonParameters](http://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

### System.Net.Mail.MailAddress[]
## OUTPUTS

### PSCustomObject
## NOTES
Author:     Dieter Koch
Email:      diko@admins-little-helper.de

## RELATED LINKS

[https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Get-MailboxAntiSpamPolicy.md](https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Get-MailboxAntiSpamPolicy.md)

