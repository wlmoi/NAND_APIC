if {[info exists ::env(PDK_ROOT)]} {
    set pdk_root $::env(PDK_ROOT)
} else {
    set pdk_root "/foss/pdks"
}

if {[info exists ::env(PDK_SETUP)]} {
    set pdk_setup $::env(PDK_SETUP)
} else {
    set pdk_setup "$pdk_root/gf180mcuC/libs.tech/netgen/gf180mcuC_setup.tcl"
}

if {![file exists $pdk_setup]} {
    set cand [glob -nocomplain "$::env(HOME)/.volare/volare/gf180mcu/versions/*/gf180mcuC/libs.tech/netgen/gf180mcuC_setup.tcl"]
    if {[llength $cand] > 0} {
        set pdk_setup [lindex $cand 0]
    }
}
set sch_netlist "xschem/gates_sch.spice"
set report_file "lvs/lvs_report.log"
set cells {nand2 and2 nor2 or2 xor2}

set out [open $report_file "w"]

if {![file exists $pdk_setup]} {
    puts $out "ERROR: PDK setup tidak ditemukan: $pdk_setup"
    close $out
    quit
}
if {![file exists $sch_netlist]} {
    puts $out "ERROR: Schematic netlist tidak ditemukan: $sch_netlist"
    close $out
    quit
}

puts $out "LVS Batch Report"
puts $out "==============="

set found_any 0

foreach c $cells {
    set lay_netlist "layout/${c}_layout.spice"
    if {![file exists $lay_netlist]} {
        puts $out "$c : MISSING $lay_netlist"
        continue
    }

    set found_any 1

    puts $out "--- $c ---"
    close $out

    lvs "$lay_netlist $c" "$sch_netlist $c" $pdk_setup $report_file

    set out [open $report_file "a"]
}

if {$found_any == 0} {
    set inv_lay "lvs/inverter_layout.spice"
    set inv_sch "lvs/inverter.spice"
    if {[file exists $inv_lay] && [file exists $inv_sch]} {
        puts $out "--- inverter (fallback) ---"
        close $out
        lvs "$inv_lay inverter" "$inv_sch inverter" $pdk_setup $report_file
        set out [open $report_file "a"]
    }
}

puts $out "LVS batch done."
close $out
quit
