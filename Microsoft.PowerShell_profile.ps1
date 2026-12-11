function Invoke-Environment {
    param
    (
        [Parameter(Mandatory=$true)]
        [string] $Command
    )

    $Command = "`"" + $Command + "`""
    cmd.exe /c "$Command > nul 2>&1 && set" | . { process {
        if ($_ -match '^([^=]+)=(.*)') {
            [System.Environment]::SetEnvironmentVariable($matches[1], $matches[2])
        }
    }}
}

function VS-Env {
    Invoke-Environment "C:\Program Files\Microsoft Visual Studio\18\Community\VC\Auxiliary\Build\vcvars64.bat"
}

Remove-Alias ls -Force -ErrorAction SilentlyContinue
function la { ls --long --all @args }
function ls { eza --icons --hyperlink --group-directories-first @args }

function rg { rg.exe --hyperlink-format=kitty @args }

$env:STARSHIP_CONFIG = "$HOME\.config\starship.toml"
if (-not (Test-Path -LiteralPath $env:STARSHIP_CONFIG)) {
    # Keep existing deployments working until the OS-specific mappings are deployed.
    $env:STARSHIP_CONFIG = "$HOME\.config\starship\config.toml"
}
Invoke-Expression (&starship init powershell)

# Initialize after Starship so its prompt does not replace zoxide's tracking hook.
Invoke-Expression (& { (zoxide init powershell --cmd cd | Out-String) })
