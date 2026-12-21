namespace collab_export;

import std;
import .internal.collab_export_core;

struct ExportBundle {
    ok:           bool = false,
    rc:           i64  = 0,
    format_code:  i64  = 0,
    snapshot_ver: i64  = 0,
    record_count: i64  = 0,
}

inline fn export_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "admin_role_required_for_export"; }
    if rc == 2 { return "unsupported_export_format"; }
    return "invalid_snapshot_version_or_records";
}

inline fn export_data(requester_role: i64, format_code: i64, snapshot_ver: i64, record_count: i64) -> ExportBundle {
    if requester_role < 3 {
        return ExportBundle { ok: false, rc: 1, .. };
    }
    if !collab_export_core::valid_fmt(format_code) {
        return ExportBundle { ok: false, rc: 2, .. };
    }
    if snapshot_ver <= 0 || record_count < 0 {
        return ExportBundle { ok: false, rc: 3, .. };
    }
    return ExportBundle { ok: true, rc: 0, format_code: format_code, snapshot_ver: snapshot_ver, record_count: record_count };
}
