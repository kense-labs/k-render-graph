namespace render_graph;

import std;
import .internal.render_graph_core;

struct GraphSchedule {
    ok:            bool = false,
    rc:            i64  = 0,
    pass_count:    i64  = 0,
    barrier_count: i64  = 0,
}

inline fn graph_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_pass_count"; }
    if rc == 2 { return "cyclic_pass_dependency"; }
    return "unknown_error";
}

inline fn schedule_passes(deps: const i64[:], n: i64) -> GraphSchedule {
    if n <= 0 || n > 8 || deps.len < n {
        return GraphSchedule { ok: false, rc: 1, .. };
    }
    let scheduled = render_graph_core::topo_count(n, deps);
    if scheduled != n {
        return GraphSchedule { ok: false, rc: 2, .. };
    }
    var edges: i64 = 0;
    for i in 0..n {
        for j in 0..n {
            if ((deps[i] >> j) & 1) == 1 { edges += 1; }
        }
    }
    return GraphSchedule { ok: true, rc: 0, pass_count: n, barrier_count: edges };
}
