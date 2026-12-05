---
external help file: MailcowHelper-help.xml
Module Name: MailcowHelper
online version: https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Set-ApiKey.md
schema: 2.0.0
---

# Set-MHApiKey

## SYNOPSIS
Updates an Api key.

## SYNTAX

```
Set-MHApiKey [-Id] <Int32[]> [[-Description] <String>] [[-Access] <String>] [[-AllowFrom] <IPNetwork[]>]
 [-SkipIpCheck] [-Enable] [-RegenerateKey] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
Updates an Api key.

## EXAMPLES

### EXAMPLE 1
```
Set-MHApiKey -Id 3 -RegenerateKey
```

Regenerate the API key for API key with ID 3.

### EXAMPLE 2
```
Set-MHApiKey -Id 5 -Description "Used by MailcowHelper"
```

Sets the description for API key with ID 5.

### EXAMPLE 3
```
Get-MHApiKey | Set-MHApiKey -AllowFrom 192.168.1.0/24 -SkipIpCheck:$false
```

Sets all existing API keys to allow usage only from network 192.168.1.0/24.

## PARAMETERS

### -Access
The type of access for the API key.
Allowed values are "Read-Only" and "Read-Write".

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

### -AllowFrom
IP network(s) to allow access from in CIDR format.

```yaml
Type: IPNetwork[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 4
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Description
Description text for the API key.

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

### -Enable
Enable or disable the API key.

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: 6
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -Id
The Api key id.

```yaml
Type: Int32[]
Parameter Sets: (All)
Aliases: ApiKeyId

Required: True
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

### -RegenerateKey
Regenerates the API key.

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

### -SkipIpCheck
Allow the key from any IP.

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: 5
Default value: False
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

### System.String
## OUTPUTS

### PSCustomObject
## NOTES
Author:     Dieter Koch
Email:      diko@admins-little-helper.de

## RELATED LINKS

[https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Set-ApiKey.md](https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Set-ApiKey.md)

