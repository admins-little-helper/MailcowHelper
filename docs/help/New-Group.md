---
external help file: MailcowHelper-help.xml
Module Name: MailcowHelper
online version: https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/New-Group.md
schema: 2.0.0
---

# New-MHGroup

## SYNOPSIS
Add one or more groups.

## SYNTAX

```
New-MHGroup [-Domain] <String> [-Name] <String> [[-Description] <String>] [[-MailAddress] <MailAddress>]
 [[-Member] <MailAddress[]>] [[-GrantSendAsFor] <String[]>] [-AllowMemberSendAsGroup] [-SogoVisible]
 [-Internal] [[-TemplateId] <Int32>] [[-Priority] <Int32>] [-Disable] [-ProgressAction <ActionPreference>]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Add one or more groups.

## EXAMPLES

### EXAMPLE 1
```
New-MHGroup -Domain example.com -Name "DistributionGroup1" -Description "Internal mail enabled group" -MailAddress DistributionGroup1@example.com -Member user1@example.com, user2@example.com -AllowMemberSendAsGroup -Internal
```

This creates a group named 'DistributionGroup1' with two members.
The group has a mail address that is reachable only internal (within the same domain).
Members of the group are allowed to send as the group.

### EXAMPLE 2
```
New-MHGroup -Domain example.com -Name "Allow to send as user3" -Description "Security Group for SendAs permission" -Member user1@example.com, user2@example.com -GrantSendAsFor user3@example.com
```

This creates a group that has no mail address but it allows the group members (user1 and user2) to send as user3@example.com.

## PARAMETERS

### -AllowMemberSendAsGroup
If specified, members are allowed to send as the group address.

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: 7
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -Description
A description for the new group.

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 3
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Disable
If specified, create the group in disabled state.

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: 12
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -Domain
The name of the domain in which to create the group.

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -GrantSendAsFor
Addresses (mailbox or alias) or domain the group members are allowed to send as.

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 6
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Internal
If specified, only accept mail from senders of the group's domain.

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: 9
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -MailAddress
Full group email address.
If omitted, no mail address is assigned to the group.

```yaml
Type: MailAddress
Parameter Sets: (All)
Aliases:

Required: False
Position: 4
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Member
The mail address of users to add as member to the new group.

```yaml
Type: MailAddress[]
Parameter Sets: (All)
Aliases: Mailbox, PrimaryAddress, SmtpAddress

Required: False
Position: 5
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
The name (unique per domain) of the new group.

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

### -Priority
The group priority.
Highest priority wins if a mailbox is in several groups with a template.

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: 11
Default value: 0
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

### -SogoVisible
If specified, show the group address as SOGo identity (requires AllowSendAs).

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: 8
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -TemplateId
The mailbox template id to use.

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: 10
Default value: 0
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

### Nothing
## OUTPUTS

### PSCustomObject
## NOTES
Author:     Dieter Koch
Email:      diko@admins-little-helper.de

## RELATED LINKS

[https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/New-Group.md](https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/New-Group.md)

