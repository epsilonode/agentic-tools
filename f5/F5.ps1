function Get-F5RegistryValue {
    param(
        [Microsoft.Win32.RegistryKey] $Hive,
        [string] $SubKeyPath,
        [string] $ValueName
    )

    $key = $Hive.OpenSubKey($SubKeyPath)
    if (-not $key) {
        return $null
    }

    try {
        $rawValue = $key.GetValue($ValueName, $null, [Microsoft.Win32.RegistryValueOptions]::DoNotExpandEnvironmentNames)
        if ($null -eq $rawValue) {
            return $null
        }

        $kind = $key.GetValueKind($ValueName)
        if ($kind -eq [Microsoft.Win32.RegistryValueKind]::MultiString) {
            return [string]::Join(';', $rawValue)
        }

        $value = [string] $rawValue
        if ($kind -eq [Microsoft.Win32.RegistryValueKind]::ExpandString) {
            $value = [System.Environment]::ExpandEnvironmentVariables($value)
        }
        return $value
    }
    finally {
        $key.Dispose()
    }
}

function Set-F5RegistryEnvironment {
    param(
        [Microsoft.Win32.RegistryKey] $Hive,
        [string] $SubKeyPath
    )

    $key = $Hive.OpenSubKey($SubKeyPath)
    if (-not $key) {
        return
    }

    try {
        foreach ($valueName in $key.GetValueNames()) {
            if ($valueName -ieq 'Path') {
                continue
            }

            $value = Get-F5RegistryValue -Hive $Hive -SubKeyPath $SubKeyPath -ValueName $valueName
            if ($null -ne $value) {
                [System.Environment]::SetEnvironmentVariable($valueName, $value, 'Process')
            }
        }
    }
    finally {
        $key.Dispose()
    }
}

Write-Host -NoNewline "Refreshing environment variables from registry for PowerShell. Please wait..."

$originalUserName = $env:USERNAME
$originalArchitecture = $env:PROCESSOR_ARCHITECTURE

Set-F5RegistryEnvironment -Hive ([Microsoft.Win32.Registry]::LocalMachine) -SubKeyPath 'SYSTEM\CurrentControlSet\Control\Session Manager\Environment'
Set-F5RegistryEnvironment -Hive ([Microsoft.Win32.Registry]::CurrentUser) -SubKeyPath 'Environment'

$machinePath = Get-F5RegistryValue -Hive ([Microsoft.Win32.Registry]::LocalMachine) -SubKeyPath 'SYSTEM\CurrentControlSet\Control\Session Manager\Environment' -ValueName 'Path'
$userPath = Get-F5RegistryValue -Hive ([Microsoft.Win32.Registry]::CurrentUser) -SubKeyPath 'Environment' -ValueName 'Path'

if ($null -ne $machinePath -or $null -ne $userPath) {
    if ([string]::IsNullOrEmpty($machinePath)) {
        $env:Path = $userPath
    } elseif ([string]::IsNullOrEmpty($userPath)) {
        $env:Path = $machinePath
    } else {
        $env:Path = "$machinePath;$userPath"
    }
}

$env:USERNAME = $originalUserName
$env:PROCESSOR_ARCHITECTURE = $originalArchitecture

Write-Host "Finished."
