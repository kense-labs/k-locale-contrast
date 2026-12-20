import std;
import locale_contrast from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for f_i in 0..6 {
        for b_i in 0..4 {
            let fg = if f_i == 0 { -1 } else if f_i == 1 { 0 } else if f_i == 2 { 100 } else if f_i == 3 { 400 } else if f_i == 4 { 1000 } else { 1200 };
            let bg = if b_i == 0 { 0 } else if b_i == 1 { 200 } else if b_i == 2 { 600 } else { 1000 };
            let exp = fg >= 0 && fg <= 1000 && bg >= 0 && bg <= 1000;
            let r = locale_contrast::check_ratio(fg, bg);
            let hi = if fg > bg { fg } else { bg };
            let lo = if fg < bg { fg } else { bg };
            let er = if exp { ((hi + 50) * 100) / (lo + 50) } else { 0 };
            let post = if exp {
                r.rc == 0 && r.ratio_x100 == er && r.pass_aa == (er >= 450) && r.pass_aaa == (er >= 700)
            } else {
                r.rc == 1 && r.ratio_x100 == 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
