import std;
import collab_export from "..";

fn main() {
    let b = collab_export::export_data(3, 1, 12, 50);
    assert(b.ok && b.format_code == 1 && b.snapshot_ver == 12 && b.record_count == 50);

    let denied = collab_export::export_data(2, 1, 12, 50);
    assert(!denied.ok && denied.rc == 1);
    assert(collab_export::export_diagnostic(denied.rc) == "admin_role_required_for_export");
    print("E2E OK");
}
