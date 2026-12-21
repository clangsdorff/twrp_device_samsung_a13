#!/system/bin/sh
# stock A13 TEEGRIS lacks EVP_PKEY_get_raw_private_key and uses HIDL HALs, only an A14 vendor can decrypt
vendor_supported() {
    vendor_mount || return 1
    [ -e "${HW}/vendor.samsung.hardware.biometrics.fingerprint-service" ] && return 0
    [ -e "${HW}/sec.android.hardware.nfc-service" ] && return 0
    sdk=$(grep -m1 '^ro.vendor.build.version.sdk=' /vendor/build.prop 2>/dev/null | cut -d= -f2)
    [ "${sdk:-0}" -ge 34 ] 2>/dev/null && return 0
    release=$(grep -m1 '^ro.vendor.build.version.release=' /vendor/build.prop 2>/dev/null | cut -d= -f2)
    [ "${release:-0}" -ge 14 ] 2>/dev/null
}
