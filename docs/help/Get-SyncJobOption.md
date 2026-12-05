---
external help file: MailcowHelper-help.xml
Module Name: MailcowHelper
online version: https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Get-SyncJobOption.md
schema: 2.0.0
---

# Get-MHSyncJobOption

## SYNOPSIS
Returns the allowed imapsync options in a sync job.

## SYNTAX

```
Get-MHSyncJobOption [-Raw] [-ProgressAction <ActionPreference>] [<CommonParameters>]
```

## DESCRIPTION
Returns the allowlist of imapsync options accepted in a sync job's 'custom_params' as option.
Rule:
true = requires a non-empty values
false = flag without value
string = regular expression the whole value must match.

## EXAMPLES

### EXAMPLE 1
```
Get-MHSyncJobOption
```

Returns the allowed imapsync options in a sync job.

## PARAMETERS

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
Position: 1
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

[https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Get-SyncJobOption.md](https://github.com/admins-little-helper/MailcowHelper/blob/main/docs/help/Get-SyncJobOption.md)

