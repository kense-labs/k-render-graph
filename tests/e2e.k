import std;
import render_graph from "..";

fn main() {
    let dag: i64[3] = [0, 1, 2];
    let r = render_graph::schedule_passes(dag[..], 3);
    assert(r.ok && r.pass_count == 3 && r.barrier_count == 2);

    let cyc: i64[3] = [0, 4, 2];
    let e = render_graph::schedule_passes(cyc[..], 3);
    assert(!e.ok && e.rc == 2);
    assert(render_graph::graph_diagnostic(e.rc) == "cyclic_pass_dependency");
    assert(render_graph::graph_diagnostic(0) == "ok");
    assert(render_graph::graph_diagnostic(1) == "invalid_pass_count");
    assert(render_graph::graph_diagnostic(2) == "cyclic_pass_dependency");
    assert(render_graph::graph_diagnostic(99) == "unknown_error");
    let cov_r_1 = render_graph::schedule_passes(dag[..], 0);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
