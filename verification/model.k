import std;
import collab_export from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let roles: const i64[4] = [1, 2, 3, 4];
    let fmts:  const i64[2] = [1, 9];
    let vers:  const i64[2] = [0, 5];
    for ri in 0..4 {
        for fi in 0..2 {
            for vi in 0..2 {
                let exp = roles[ri] >= 3 && fmts[fi] == 1 && vers[vi] > 0;
                let r = collab_export::export_data(roles[ri], fmts[fi], vers[vi], 10);
                let post = if exp { r.rc == 0 && r.snapshot_ver == 5 } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
