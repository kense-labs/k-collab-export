import std;
import collab_export from "..";

fn main() {
    let b = collab_export::export_data(3, 1, 12, 50);
    assert(b.ok && b.format_code == 1 && b.snapshot_ver == 12 && b.record_count == 50);

    let denied = collab_export::export_data(2, 1, 12, 50);
    assert(!denied.ok && denied.rc == 1);
    assert(collab_export::export_diagnostic(denied.rc) == "admin_role_required_for_export");

    let b2 = collab_export::export_data(3, 99, 12, 50);
    assert(!b2.ok && b2.rc == 2);
    let b3 = collab_export::export_data(3, 1, 0, 50);
    assert(!b3.ok && b3.rc == 3);
    assert(collab_export::export_diagnostic(0) == "ok");
    assert(collab_export::export_diagnostic(2) == "unsupported_export_format");
    assert(collab_export::export_diagnostic(3) == "invalid_snapshot_version_or_records");
    print("E2E OK");
}
