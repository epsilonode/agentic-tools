# elevate.ps1 — Run any command + args elevated via Start-Process

$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

if ($isAdmin) {
    & $args[0] @($args | Select-Object -Skip 1)
    exit
}

Write-Host "Elevating to Administrator..." -ForegroundColor Yellow

if ($args.Count -gt 1) {
    $p = Start-Process $args[0] -ArgumentList ($args[1..$args.Count] -join ' ') -Verb RunAs -Wait -PassThru
} else {
    $p = Start-Process $args[0] -Verb RunAs -Wait -PassThru
}
exit $p.ExitCode
