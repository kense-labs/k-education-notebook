import std;
import education_notebook from "..";

fn main() {
    let ks: const i64[3]  = [1, 2, 2];
    let ex: const i64[3]  = [0, 1, 2];
    let cp: const bool[3] = [true, true, true];
    let r = education_notebook::read_notebook(ks[..], ex[..], cp[..], 3);
    assert(r.ok && r.markdown_cells == 1 && r.code_cells == 2);

    let dup_ex: const i64[3] = [0, 2, 2];
    let bad = education_notebook::read_notebook(ks[..], dup_ex[..], cp[..], 3);
    assert(!bad.ok && bad.rc == 4);
    assert(education_notebook::notebook_diagnostic(bad.rc) == "non_monotonic_execution_count");
    print("E2E OK");
}
