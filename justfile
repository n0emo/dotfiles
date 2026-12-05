set windows-shell := ["powershell.exe", "-NoLogo", "-NoProfile", "-NonInteractive", "-Command"]

deploy:
    dotter deploy

# Create a host-local selection without overwriting an existing one.
[unix]
init:
    #!/bin/sh
    set -eu
    if [ -e .dotter/local.toml ] || [ -L .dotter/local.toml ]; then
        printf '%s\n' '.dotter/local.toml already exists; leaving it unchanged.'
        exit 0
    fi
    set -C
    printf '%s\n' 'includes = [".dotter/{{ os() }}.toml"]' 'packages = []' > .dotter/local.toml

[windows]
init:
    @$ErrorActionPreference = 'Stop'; \
    if (Test-Path -LiteralPath '.dotter/local.toml') { \
        Write-Host '.dotter/local.toml already exists; leaving it unchanged.' \
    } else { \
        New-Item -Path '.dotter/local.toml' -ItemType File -Value "includes = [`".dotter/windows.toml`"]`npackages = []`n" | Out-Null \
    }
