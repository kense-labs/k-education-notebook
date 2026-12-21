namespace education_notebook;

import std;
import .internal.education_notebook_core;

struct NotebookSummary {
    ok:             bool = false,
    rc:             i64  = 0,
    markdown_cells: i64  = 0,
    code_cells:     i64  = 0,
}

inline fn notebook_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_notebook_cells"; }
    if rc == 2 { return "invalid_cell_kind"; }
    if rc == 3 { return "code_cell_compile_error"; }
    return "non_monotonic_execution_count";
}

inline fn read_notebook(kinds: const i64[:], exec_nums: const i64[:], compiled: const bool[:], n: i64) -> NotebookSummary {
    if n <= 0 || n > 16 || n > kinds.len || n > exec_nums.len || n > compiled.len {
        return NotebookSummary { ok: false, rc: 1, .. };
    }
    var md:        i64 = 0;
    var code:      i64 = 0;
    var last_exec: i64 = 0;
    for i in 0..n {
        if !education_notebook_core::valid_cell_kind(kinds[i]) {
            return NotebookSummary { ok: false, rc: 2, .. };
        }
        if kinds[i] == 1 {
            md += 1;
        } else {
            if !compiled[i] { return NotebookSummary { ok: false, rc: 3, .. }; }
            if exec_nums[i] <= last_exec { return NotebookSummary { ok: false, rc: 4, .. }; }
            last_exec = exec_nums[i];
            code += 1;
        }
    }
    return NotebookSummary { ok: true, rc: 0, markdown_cells: md, code_cells: code };
}
