---
external help file: MailcowHelper-help.xml
Module Name: MailcowHelper
online version: https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Get-SyncJob.md
schema: 2.0.0
---

# Get-MHSyncJob

## SYNOPSIS
Get information about all sync jobs on the mailcow server.

## SYNTAX

```
Get-MHSyncJob [[-Identity] <MailAddress[]>] [-IncludeLog] [-Raw] [-ProgressAction <ActionPreference>]
 [<CommonParameters>]
```

## DESCRIPTION
Get information about all sync jobs on the mailcow server.

## EXAMPLES

### EXAMPLE 1
```
Get-MHSyncJob
```

Returns all sync jobs.

### EXAMPLE 2
```
Get-MHSyncJob -Identity user@domain.tld
```

Returns all sync jobs configured for user 'user@domain.tld'.

## PARAMETERS

### -Identity
The mail address of the mailbox for which to get information.

```yaml
Type: MailAddress[]
Parameter Sets: (All)
Aliases: Mailbox

Required: False
Position: 1
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -IncludeLog
Includes logs for each sync job.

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
Position: 3
Default value: False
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

[https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Get-SyncJob.md](https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Get-SyncJob.md)

