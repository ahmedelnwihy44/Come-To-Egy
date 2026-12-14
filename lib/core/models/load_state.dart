/// Shared state of a screen that loads data (CLAUDE.md §7: loading, empty,
/// error and offline states).
enum LoadState { initial, loading, loaded, empty, error }
