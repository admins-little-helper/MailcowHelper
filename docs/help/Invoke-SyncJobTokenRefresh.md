---
external help file: MailcowHelper-help.xml
Module Name: MailcowHelper
online version: https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Invoke-SyncJobTokenRefresh.md
schema: 2.0.0
---

# Invoke-MHSyncJobTokenRefresh

## SYNOPSIS
Force an OAuth2 access-token refresh for a XOAUTH2 client_credentials source.

## SYNTAX

```
Invoke-MHSyncJobTokenRefresh [-Id] <Int64[]> [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
Force an OAuth2 access-token refresh for a XOAUTH2 client_credentials source.

## EXAMPLES

### EXAMPLE 1
```
Invoke-MHSyncJobTokenRefresh -Id 3
```

This will force a refresh of the OAuth2 access-token of sync source with id 3.

## PARAMETERS

### -Id
The id of the sync source using oauth for which to refresh the token.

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

[https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Invoke-SyncJobTokenRefresh.md](https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Invoke-SyncJobTokenRefresh.md)

