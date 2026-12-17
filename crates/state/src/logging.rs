use std::path::PathBuf;

const FILE: &str = "marq.log";

/// The file the running MARQ appends its log to, `marq.log` under the platform's
/// state folder, or the cache folder where the platform has none. `None` when neither is known.
pub fn log_file() -> Option<PathBuf> {
    let root = dirs::state_dir().or_else(dirs::cache_dir)?;

    Some(root.join("marq").join(FILE))
}
