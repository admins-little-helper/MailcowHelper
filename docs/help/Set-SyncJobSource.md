---
external help file: MailcowHelper-help.xml
Module Name: MailcowHelper
online version: https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Set-SyncJobSource.md
schema: 2.0.0
---

# Set-MHSyncJobSource

## SYNOPSIS
Updates a sync job source configuration on the mailcow server.

## SYNTAX

```
Set-MHSyncJobSource [-Id] <Int32> [[-Name] <String>] [[-Description] <String>] [[-Hostname] <String>]
 [[-Port] <Int32>] [[-Encryption] <String>] [-SkipVerifyCert] [[-AuthenticationType] <String>]
 [[-OAuthFlow] <String>] [[-OAuthAuthorizeEndpoint] <Uri>] [[-OAuthTokenEndpoint] <Uri>]
 [[-OAuthUserinfoEndpoint] <Uri>] [[-OAuthClientId] <String>] [[-OAuthClientSecret] <SecureString>]
 [[-OAuthScope] <String>] [[-OAuthExtraParams] <Hashtable>] [[-Scope] <String>] [[-Domain] <String[]>]
 [[-Mailbox] <MailAddress[]>] [-Enable] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## DESCRIPTION
Updates a sync job source configuration on the mailcow server.

## EXAMPLES

### EXAMPLE 1
```
Set-MHSyncJobSource -Id 3 -Port 993 -SkipVerifyCert
```

Sets port to number 993 and enables to skip certificate checks for the sync job source with id 3.

## PARAMETERS

### -AuthenticationType
Authentication mechanism.

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 7
Default value: LOGIN
Accept pipeline input: False
Accept wildcard characters: False
```

### -Description
Free text shown in the UI, max.
255 characters.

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

### -Domain
The name of the domain when scope is domain.

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 17
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Enable
Enable or disable the sync job source.

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -Encryption
The type of encryption to use for the remote mail server.

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 6
Default value: TLS
Accept pipeline input: False
Accept wildcard characters: False
```

### -Hostname
The hostname of the remote mail server from where to sync

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 4
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Id
The ID number for the sync job source to update.

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: 0
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Mailbox
The mail address of the mailbox when scope is user.

```yaml
Type: MailAddress[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 18
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Name
The name of the sync job source.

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

### -OAuthAuthorizeEndpoint
Authorize URL, required for authorization_code.
Must be an https:// URL without credentials and with a valid hostname.

```yaml
Type: Uri
Parameter Sets: (All)
Aliases:

Required: False
Position: 9
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -OAuthClientId
OAuth2 client id, required for XOAUTH2.

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 12
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -OAuthClientSecret
OAuth2 client secret.

```yaml
Type: SecureString
Parameter Sets: (All)
Aliases:

Required: False
Position: 13
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -OAuthExtraParams
Optional extra token request parameters

```yaml
Type: Hashtable
Parameter Sets: (All)
Aliases:

Required: False
Position: 15
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -OAuthFlow
XOAUTH2 grant type.

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 8
Default value: Client_credentials
Accept pipeline input: False
Accept wildcard characters: False
```

### -OAuthScope
OAuth2 scope, required for XOAUTH2.

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 14
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -OAuthTokenEndpoint
Token URL, required for XOAUTH2.
Must be an https:// URL without credentials and with a valid hostname.

```yaml
Type: Uri
Parameter Sets: (All)
Aliases:

Required: False
Position: 10
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -OAuthUserinfoEndpoint
Optional identity endpoint for authorization_code (used when the token response has no usable id_token).
Must be an https:// URL without credentials and with a valid hostname.

```yaml
Type: Uri
Parameter Sets: (All)
Aliases:

Required: False
Position: 11
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Port
The IMAP port number on the remote mail server.

```yaml
Type: Int32
Parameter Sets: (All)
Aliases:

Required: False
Position: 5
Default value: 993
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

### -Scope
The target scope.

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 16
Default value: All
Accept pipeline input: False
Accept wildcard characters: False
```

### -SkipVerifyCert
If specified, disables the server certificate check.

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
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

### System.Int32[]
## OUTPUTS

### PSCustomObject
## NOTES
Author:     Dieter Koch
Email:      diko@admins-little-helper.de

## RELATED LINKS

[https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Set-SyncJobSource.md](https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Set-SyncJobSource.md)

