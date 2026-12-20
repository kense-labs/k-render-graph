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
    print("E2E OK");
}
