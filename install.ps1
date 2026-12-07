# Installs postlight on Windows: uv if it is missing, then the latest
# Poststudio release. Afterwards `postlight` keeps itself on the latest.
#   irm https://raw.githubusercontent.com/postlight-ai/poststudio-skills/main/install.ps1 | iex
# The script block keeps these settings out of the engineer's own session.
& {
    $ErrorActionPreference = "Stop"
    # Only uv's own Python, so a missing or broken system Python never matters.
    $env:UV_PYTHON_PREFERENCE = "only-managed"
    $latest = $env:POSTLIGHT_LATEST_URL
    if (-not $latest) {
        $latest = "https://github.com/postlight-ai/poststudio-skills/releases/latest/download/latest.json"
    }

    if (-not (Get-Command uv -ErrorAction SilentlyContinue)) {
        Write-Host "postlight  installing uv"
        powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"
        $env:Path = "$env:USERPROFILE\.local\bin;$env:Path"
    }

    $release = Invoke-RestMethod -Uri $latest -TimeoutSec 30
    if (-not $release.wheel) {
        throw "postlight  could not read $latest; check the internet and run this again"
    }

    uv tool install --force --python 3.13 "poststudio @ $($release.wheel)"
    if ($LASTEXITCODE -ne 0) { throw "postlight  uv could not install Poststudio" }
    uv tool update-shell | Out-Null

    $signin = ""
    if (-not (Get-Command claude -ErrorAction SilentlyContinue)) {
        Write-Host "postlight  installing Claude Code"
        $claudeUrl = $env:CLAUDE_INSTALL_URL
        if (-not $claudeUrl) { $claudeUrl = "https://claude.ai/install.ps1" }
        try {
            Invoke-Expression (Invoke-RestMethod -Uri $claudeUrl)
        } catch {
            throw "postlight  Claude Code did not install; run this yourself, then run this again: irm https://claude.ai/install.ps1 | iex"
        }
        $env:Path = "$env:USERPROFILE\.local\bin;$env:Path"
        $signin = "type claude once and sign in with your Claude account, then "
    }
    Write-Host "postlight  installed. Open a new terminal in your project folder, ${signin}type: postlight"
}
