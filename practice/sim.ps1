param(
    [string]$name,
    [switch]$wave
)

try {
    if ($wave) {
        xvlog "$name.v" "tb_$name.v" && xelab "tb_$name" -debug typical -s "sim_$name" && xsim "sim_$name" -gui
    } else {
        xvlog "$name.v" "tb_$name.v" && xelab "tb_$name" -s "sim_$name" && xsim "sim_$name" -runall
    }
}
finally {
    Remove-Item -Recurse -Force xsim.dir, .Xil, xvlog.*, xelab.*, xsim*.log, xsim*.jou, *.pb, *.wdb -ErrorAction SilentlyContinue
}