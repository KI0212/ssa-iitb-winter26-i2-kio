param(
    [string]$name,
    [string[]]$deps = @(),
    [switch]$wave
)

$files = @("$name.v", "tb_$name.v") + ($deps | ForEach-Object { "$_.v" })

try {
    if ($wave) {
        xvlog $files && xelab "tb_$name" -debug typical -s "sim_$name" && xsim "sim_$name" -gui
    } else {
        xvlog $files && xelab "tb_$name" -s "sim_$name" && xsim "sim_$name" -runall
    }
}
finally {
    Remove-Item -Recurse -Force xsim.dir, .Xil, xvlog.*, xelab.*, xsim*.log, xsim*.jou, *.pb, *.wdb -ErrorAction SilentlyContinue
}