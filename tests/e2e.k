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

    let e1 = education_notebook::read_notebook(ks[..], ex[..], cp[..], 0);
    assert(!e1.ok && e1.rc == 1);
    let bad_k: const i64[3] = [9, 2, 2];
    let e2 = education_notebook::read_notebook(bad_k[..], ex[..], cp[..], 3);
    assert(!e2.ok && e2.rc == 2);
    let bad_cp: const bool[3] = [true, false, true];
    let e3 = education_notebook::read_notebook(ks[..], ex[..], bad_cp[..], 3);
    assert(!e3.ok && e3.rc == 3);
    assert(education_notebook::notebook_diagnostic(0) == "ok");
    assert(education_notebook::notebook_diagnostic(1) == "empty_notebook_cells");
    assert(education_notebook::notebook_diagnostic(2) == "invalid_cell_kind");
    assert(education_notebook::notebook_diagnostic(3) == "code_cell_compile_error");
    print("E2E OK");
}
