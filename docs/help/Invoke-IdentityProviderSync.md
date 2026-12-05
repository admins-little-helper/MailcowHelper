---
external help file: MailcowHelper-help.xml
Module Name: MailcowHelper
online version: https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Invoke-IdentityProviderSync.md
schema: 2.0.0
---

# Invoke-MHIdentityProviderSync

## SYNOPSIS
Queues an identity sync run (Keycloak and LDAP) that starts within a minute.

## SYNTAX

```
Invoke-MHIdentityProviderSync [[-Mode] <String>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
Queues an identity sync run (Keycloak and LDAP) that starts within a minute.

## EXAMPLES

### EXAMPLE 1
```
Invoke-MHIdentityProviderSync
```

Queues an identity sync run (Keycloak and LDAP) that starts within a minute

## PARAMETERS

### -Mode
Specifies the mode for the triggered sync.
Allowed values: "Preview", "Run", "Force"
Preview: Lists the changes without applying them
Run:     applies changes
Force:  applies them without the change limit (offboarding_limit)

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 1
Default value: Preview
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

[https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Invoke-IdentityProviderSync.md](https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Invoke-IdentityProviderSync.md)

