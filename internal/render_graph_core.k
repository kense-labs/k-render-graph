namespace render_graph_core;

import std;

inline fn topo_count(n: i64, deps: const i64[:]) -> i64 {
    var done:      i64[8] = [0; 8];
    var scheduled: i64    = 0;
    for _ in 0..n {
        var picked: i64 = -1;
        for i in 0..n {
            if done[i] == 0 {
                var ready = true;
                for j in 0..n {
                    if ((deps[i] >> j) & 1) == 1 && done[j] == 0 {
                        ready = false;
                        break;
                    }
                }
                if ready {
                    picked = i;
                    break;
                }
            }
        }
        if picked < 0 { break; }
        done[picked & 7] = 1;
        scheduled += 1;
    }
    return scheduled;
}
