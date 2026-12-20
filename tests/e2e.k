import std;
import locale_contrast from "..";

fn main() {
    let bw = locale_contrast::check_ratio(0, 1000);
    assert(bw.ok && bw.ratio_x100 == 2100 && bw.pass_aa && bw.pass_aaa);

    let bad = locale_contrast::check_ratio(-10, 500);
    assert(!bad.ok && bad.rc == 1);
    assert(locale_contrast::contrast_diagnostic(bad.rc) == "luminance_out_of_range");

    let low = locale_contrast::check_ratio(400, 500);
    assert(low.ok && !low.pass_aa && !low.pass_aaa);
    assert(locale_contrast::contrast_diagnostic(0) == "ok");
    assert(locale_contrast::contrast_diagnostic(1) == "luminance_out_of_range");
    assert(locale_contrast::contrast_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
