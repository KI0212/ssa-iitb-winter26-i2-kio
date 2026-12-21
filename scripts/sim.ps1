param(
    [Parameter(Mandatory, Position = 0)]
    [string]$top,

    [switch]$wave,
    [switch]$log,

    [Parameter(Mandatory, ValueFromRemainingArguments)]
    [string[]]$sources
)

$resolved = foreach ($pattern in $sources) {
    (Resolve-Path -Path $pattern -ErrorAction Stop).Path
}

try {
    xvlog $resolved
    if ($LASTEXITCODE -ne 0) { return }

    if ($wave) {
        xelab $top -debug typical -s "sim_$top"
        if ($LASTEXITCODE -ne 0) { return }
        xsim "sim_$top" -gui
    }
    else {
        xelab $top -s "sim_$top"
        if ($LASTEXITCODE -ne 0) { return }

        if ($log) {
            New-Item -ItemType Directory -Force -Path "results" | Out-Null
            xsim "sim_$top" -runall | Tee-Object -FilePath "results\${top}.log"
        }
        else {
            xsim "sim_$top" -runall
        }
    }
}
finally {
    Remove-Item -Recurse -Force xsim.dir, .Xil, xvlog.*, xelab.*, xsim*.log, xsim*.jou, *.pb, *.wdb -ErrorAction SilentlyContinue
}