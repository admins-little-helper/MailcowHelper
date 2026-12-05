---
external help file: MailcowHelper-help.xml
Module Name: MailcowHelper
online version: https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Get-GroupSogoPermission.md
schema: 2.0.0
---

# Get-MHGroupSogoPermission

## SYNOPSIS
Returns information about SOGo permissions set for one or more mailcow groups.

## SYNTAX

### Identity (Default)
```
Get-MHGroupSogoPermission [[-Identity] <String[]>] [-Raw] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

### Domain
```
Get-MHGroupSogoPermission [-Domain] <String[]> [-Raw] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns information about SOGo permissions set for one or more mailcow groups.

## EXAMPLES

### EXAMPLE 1
```
Get-MHGroupSogoPermission -Identity 3
```

Get SOGo permission set for group with GroupId 3.

### EXAMPLE 2
```
Get-MHGroupSogoPermission
```

Get SOGo permission set for all group.

### EXAMPLE 3
```
Get-MHGroupSogoPermission -Domain example.com
```

Get SOGo permission set for all groups in domain 'example.com'.

## PARAMETERS

### -Domain
The name of the domain for which to get group SOGo permission information.

```yaml
Type: String[]
Parameter Sets: Domain
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Identity
The id of the group for which to get SOGo permission information.

```yaml
Type: String[]
Parameter Sets: Identity
Aliases: Group

Required: False
Position: 1
Default value: All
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

### -Raw
Return the result in raw format as returned by Invoke-WebRequest.

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: 2
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### CommonParameters
This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable, -InformationAction, -InformationVariable, -OutVariable, -OutBuffer, -PipelineVariable, -Verbose, -WarningAction, and -WarningVariable. For more information, see [about_CommonParameters](http://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

### System.String[]
## OUTPUTS

### PSCustomObject
## NOTES
Author:     Dieter Koch
Email:      diko@admins-little-helper.de

## RELATED LINKS

[https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Get-GroupSogoPermission.md](https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Get-GroupSogoPermission.md)

