path search +layout

set cells {}
foreach f [glob -nocomplain "layout/*.mag"] {
    lappend cells [file rootname [file tail $f]]
}

foreach c $cells {
    if {![file exists "layout/$c.mag"]} {
        puts "$c : MISSING layout/$c.mag"
        continue
    }
    load $c
    select top cell
    extract all
    ext2spice lvs
    ext2spice
    set netfile "layout/${c}_layout.spice"
    puts "Save netlist: $netfile"
    save $netfile
}
quit -noprompt
