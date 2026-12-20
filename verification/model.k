import std;
import education_notebook from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let e2s: const i64[4]  = [0, 1, 2, 3];
    let c2s: const bool[2] = [false, true];
    let k1s: const i64[2]  = [2, 9];
    for ei in 0..4 {
        for ci in 0..2 {
            for ki in 0..2 {
                let ks: const i64[2]  = [k1s[ki], 2];
                let ex: const i64[2]  = [1, e2s[ei]];
                let cp: const bool[2] = [true, c2s[ci]];
                let exp = k1s[ki] == 2 && c2s[ci] && e2s[ei] > 1;
                let r = education_notebook::read_notebook(ks[..], ex[..], cp[..], 2);
                let post = if exp { r.rc == 0 && r.code_cells == 2 } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
