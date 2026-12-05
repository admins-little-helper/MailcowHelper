---
external help file: MailcowHelper-help.xml
Module Name: MailcowHelper
online version: https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Set-GroupSogoPermission.md
schema: 2.0.0
---

# Set-MHGroupSogoPermission

## SYNOPSIS
Sets (overwrites) permission to access a mailbox's calendar or contact folder a mailcow group.

## SYNTAX

```
Set-MHGroupSogoPermission [-Id] <Int64[]> [-Owner] <MailAddress[]> [[-Type] <String>] [[-Folder] <String>]
 [-Access] <String> [-Subscribe] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Sets (overwrites) permission to access a mailbox's calendar or contact folder a mailcow group.

## EXAMPLES

### EXAMPLE 1
```
Set-MHGroupSogoPermission -Id 6 -Owner SharedMailbox@example.com -Rights Read -Subscribe
```

Sets read permission to the mailbox 'SharedMailbox@example.com' for the members of the group with ID 6.
Any pre-existing permission granted for group with id 6 are overwritten.

## PARAMETERS

### -Access
The type of access to grant.
Allowed values are "Read", "Write".

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: True
Position: 3
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Folder
The folder name.

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 3
Default value: Personal
Accept pipeline input: False
Accept wildcard characters: False
```

### -Id
The id of the group for which to add permission.

```yaml
Type: Int64[]
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Owner
The mail address of the mailbox to grant access to for the group.

```yaml
Type: MailAddress[]
Parameter Sets: (All)
Aliases: Mailbox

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

### -Subscribe
If specified, the SOGo folders are subscribed for the group members.

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: 4
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -Type
The item type.
Allowed values are "Calendar", "Contacts".

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 3
Default value: Calendar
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

### System.Int64
## OUTPUTS

### PSCustomObject
## NOTES
Author:     Dieter Koch
Email:      diko@admins-little-helper.de

## RELATED LINKS

[https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Set-GroupSogoPermission.md](https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Set-GroupSogoPermission.md)

