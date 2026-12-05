---
external help file: MailcowHelper-help.xml
Module Name: MailcowHelper
online version: https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Rename-Mailbox.md
schema: 2.0.0
---

# Rename-MHMailbox

## SYNOPSIS
Rename the local part of a mailbox's mail address (the part before the @).

## SYNTAX

```
Rename-MHMailbox [-Identity] <MailAddress[]> [[-NewName] <String>] [-CreateAlias]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Rename the local part of a mailbox's mail address (the part before the @).

## EXAMPLES

### EXAMPLE 1
```
Rename-MHMailbox -Identity "user1@example.com" -NewName "user2"
```

Renames the mailbox of user1@example.com to user2@example.com

### EXAMPLE 2
```
Rename-MHMailbox -Identity "user1@example.com" -NewName "user2" -CreateAlias
```

Renames the mailbox of user1@example.com to user2@example.com and creates an alias with "user1@example.com" for the new mailbox name.

## PARAMETERS

### -CreateAlias
Create an alias from the old to the new address.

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

### -Identity
The mail address of the mailbox to rename.

```yaml
Type: MailAddress[]
Parameter Sets: (All)
Aliases: Mailbox

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -NewName
The local part of the of the username (the part before the @).

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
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

### System.Net.Mail.MailAddress[]
## OUTPUTS

### PSCustomObject
## NOTES
Author:     Dieter Koch
Email:      diko@admins-little-helper.de

## RELATED LINKS

[https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Rename-Mailbox.md](https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Rename-Mailbox.md)

