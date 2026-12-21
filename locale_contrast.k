namespace locale_contrast;

import std;
import .internal.locale_contrast_core;

struct ContrastResult {
    ok:         bool = false,
    rc:         i64  = 0,
    ratio_x100: i64  = 0,
    pass_aa:    bool = false,
    pass_aaa:   bool = false,
}

inline fn contrast_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "luminance_out_of_range"; }
    return "unknown_error";
}

// lum_fg, lum_bg in [0, 1000] representing [0.0, 1.0]
inline fn check_ratio(lum_fg: i64, lum_bg: i64) -> ContrastResult {
    if lum_fg < 0 || lum_fg > 1000 || lum_bg < 0 || lum_bg > 1000 {
        return ContrastResult { ok: false, rc: 1, .. };
    }
    let hi = locale_contrast_core::max_i64(lum_fg, lum_bg);
    let lo = locale_contrast_core::min_i64(lum_fg, lum_bg);
    let ratio_x100 = ((hi + 50) * 100) / (lo + 50);
    return ContrastResult {
        ok:         true,
        rc:         0,
        ratio_x100: ratio_x100,
        pass_aa:    ratio_x100 >= 450,
        pass_aaa:   ratio_x100 >= 700,
    };
}
