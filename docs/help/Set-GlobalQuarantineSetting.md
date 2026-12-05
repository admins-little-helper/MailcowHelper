---
external help file: MailcowHelper-help.xml
Module Name: MailcowHelper
online version: https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Set-GlobalQuarantineSetting.md
schema: 2.0.0
---

# Set-MHGlobalQuarantineSetting

## SYNOPSIS
Updates the global quarantine settings.

## SYNTAX

```
Set-MHGlobalQuarantineSetting [[-RetentionSize] <Int64>] [[-MaxItemSize] <Int64>] [[-MaxScore] <Int64>]
 [[-MaxAge] <Int64>] [[-ReleaseFormat] <String>] [-ExcludeDomain] <String[]> [[-Sender] <MailAddress>]
 [[-Subject] <String>] [[-BccNotfication] <MailAddress>] [[-RedirectRecipient] <MailAddress>]
 [[-HtmlTemplate] <String>] [-ProgressAction <ActionPreference>] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## DESCRIPTION
Updates the global quarantine settings.

Important note: Values not specified are reset to default values.
This is a limitation of the API.
Also it is not possible to retrieve the current settings via API.
So use on your own risk and know what you do.

## EXAMPLES

### EXAMPLE 1
```
Set-MHGlobalQuarantineSetting -MaxAge 90
```

Set the global quarantine to keep messages for a maximum of 90 days.
All other values are reset to default.

### EXAMPLE 2
```
$HTMLTemplate = Get-Content -Path C:\Temp\MyNotifcationTemplate.html
Set-MHGlobalQuarantineSetting -HTMLTemplate $HTMLTemplate
```

Set the global quarantine HTML Template to the content of C:\Temp\MyNotifcationTemplate.html

## PARAMETERS

### -BccNotfication
The address that gets a copy of every notification

```yaml
Type: MailAddress
Parameter Sets: (All)
Aliases:

Required: False
Position: 9
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ExcludeDomain
The name of the domain or alias domain to exclude from quarantine.

```yaml
Type: String[]
Parameter Sets: (All)
Aliases: Domain

Required: True
Position: 6
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -HtmlTemplate
HTML template of the notification.

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 11
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -MaxAge
The number of days an item is kept; 0 or less becomes 365.
Default by MailcowHelper is 365 days.

```yaml
Type: Int64
Parameter Sets: (All)
Aliases:

Required: False
Position: 4
Default value: 365
Accept pipeline input: False
Accept wildcard characters: False
```

### -MaxItemSize
The maximum size in MiB of a quarantined message; 0 disables the quarantine.
Default by MailcowHelper is 100 MiB.

```yaml
Type: Int64
Parameter Sets: (All)
Aliases:

Required: False
Position: 2
Default value: 100
Accept pipeline input: False
Accept wildcard characters: False
```

### -MaxScore
Disables notification for messages with a higher spam score; empty = no limit.

```yaml
Type: Int64
Parameter Sets: (All)
Aliases:

Required: False
Position: 3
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

### -RedirectRecipient
The address that gets all notifications instead of the mailbox.

```yaml
Type: MailAddress
Parameter Sets: (All)
Aliases:

Required: False
Position: 10
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ReleaseFormat
Deliver released messages as they are or as an attachment of a new message.
Default is 'Raw'.

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 5
Default value: Raw
Accept pipeline input: False
Accept wildcard characters: False
```

### -RetentionSize
The number of items kept per mailbox; 0 disables the quarantine.
Default by MailcowHelper is 10000.

```yaml
Type: Int64
Parameter Sets: (All)
Aliases:

Required: False
Position: 1
Default value: 10000
Accept pipeline input: False
Accept wildcard characters: False
```

### -Sender
The sender address to use for notification.

```yaml
Type: MailAddress
Parameter Sets: (All)
Aliases:

Required: False
Position: 7
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Subject
The subject of the notification.

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 8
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

[https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Set-GlobalQuarantineSetting.md](https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Set-GlobalQuarantineSetting.md)

