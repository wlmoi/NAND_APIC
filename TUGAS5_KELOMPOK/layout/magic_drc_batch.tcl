path search +layout

set cells {}
foreach f [glob -nocomplain "layout/*.mag"] {
    lappend cells [file rootname [file tail $f]]
}
set report [open "layout/drc_report.txt" "w"]

puts $report "DRC Batch Report"
puts $report "================"
puts $report "Tool   : Magic"
puts $report "Tech   : GF180MCU C"

if {[llength $cells] == 0} {
    puts $report "No .mag files found in layout/."
    close $report
    quit -noprompt
}

foreach c $cells {
    if {![file exists "layout/$c.mag"]} {
        puts $report "$c : MISSING layout/$c.mag"
        continue
    }

    load $c
    select top cell
    drc check
    set drc_count [drc count total]
    if {$drc_count eq ""} {
        set drc_count 0
    }
    puts $report "$c : violations=$drc_count"
}

close $report
quit -noprompt
