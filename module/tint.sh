#!/system/bin/sh
# tint.sh state|bit|max|mine   used by the buttons in the WebUI
# Changes one HyperOS setting: the colour temperature picked in Settings > Display > Colour scheme.
# HyperOS remembers it by itself, so nothing here runs at startup.
K=screen_color_level
get() { settings --user 0 get system "$1"; }
case "$1" in
    state)
        c=$(get $K) || { echo "! Could not read the setting."; exit 1; }
        case "$c" in
            -10192641) s=bit ;;
            -10197761) s=max ;;
            -9924353) s=mine ;;
            *) s=other ;;
        esac
        # 4 = expert colours: HyperOS ignores the colour temperature then
        [ "$(get screen_optimize_mode)" = 4 ] && s="$s expert"
        echo "$s"; exit 0 ;;
    bit) v=-10192641 ;;     # 100,120,255
    max) v=-10197761 ;;     # 100,100,255, the driver goes no lower than 100
    mine) v=-9924353 ;;     # 104,144,255
    *) echo "! Use state, bit, max or mine."; exit 1 ;;
esac
settings --user 0 put system $K "$v"
[ "$(get $K)" = "$v" ] || { echo "! The phone did not accept the change."; exit 1; }
echo "$1"
