namespace datafile_zarr;

import std;
import .internal.datafile_zarr_core;

struct ZarrChunk {
    ok:          bool = false,
    rc:          i64  = 0,
    chunk_id:    i64  = 0,
    chunk_bytes: i64  = 0,
}

inline fn zarr_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_zarr_shape_or_dtype"; }
    return "chunk_coord_out_of_bounds";
}

inline fn read_chunk(shape_x: i64, shape_y: i64, chunk_x: i64, chunk_y: i64, elem_bytes: i64, cx: i64, cy: i64) -> ZarrChunk {
    if shape_x <= 0 || shape_y <= 0 || chunk_x <= 0 || chunk_y <= 0 || elem_bytes <= 0 {
        return ZarrChunk { ok: false, rc: 1, .. };
    }
    let nx = datafile_zarr_core::ceil_div(shape_x, chunk_x);
    let ny = datafile_zarr_core::ceil_div(shape_y, chunk_y);
    if cx < 0 || cy < 0 || cx >= nx || cy >= ny {
        return ZarrChunk { ok: false, rc: 2, .. };
    }
    return ZarrChunk { ok: true, rc: 0, chunk_id: cy * nx + cx, chunk_bytes: chunk_x * chunk_y * elem_bytes };
}
