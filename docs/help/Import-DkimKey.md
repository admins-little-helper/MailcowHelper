---
external help file: MailcowHelper-help.xml
Module Name: MailcowHelper
online version: https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Import-DkimKey.md
schema: 2.0.0
---

# Import-MHDkimKey

## SYNOPSIS
Imports an RSA private key as the DKIM key of a domain.

## SYNTAX

### FilePath (Default)
```
Import-MHDkimKey [[-Identity] <String[]>] [-FilePath] <FileInfo> [-DkimSelector] <String> [-Overwrite]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### PrivateKeyString
```
Import-MHDkimKey [[-Identity] <String[]>] [-PrivateKeyString] <String> [-DkimSelector] <String> [-Overwrite]
 [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Imports an RSA private key as the DKIM key of a domain.

## EXAMPLES

### EXAMPLE 1
```
Import-MHDkimKey
```

## PARAMETERS

### -DkimSelector
The DKIM selector string for which to set the key.

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: True
Position: 3
Default value: Dkim
Accept pipeline input: False
Accept wildcard characters: False
```

### -FilePath
The path to a file containing the private key in PEM format.

```yaml
Type: FileInfo
Parameter Sets: FilePath
Aliases:

Required: True
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Identity
The name of the domain for which to import a DKIM key.

```yaml
Type: String[]
Parameter Sets: (All)
Aliases: Domain

Required: False
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Overwrite
Overwrite any existing DKIM key.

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

### -PrivateKeyString
The private key string in PEM format.

```yaml
Type: String
Parameter Sets: PrivateKeyString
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

[https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Import-DkimKey.md](https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Import-DkimKey.md)

