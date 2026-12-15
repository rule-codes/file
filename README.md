# file

Use this package when you need a value that names one file by its path, to pass around, compare or use as a key, without touching the file system. Start from `File`. To read, write, list, copy, move or delete files, use file-system, which extends `File` with those operations. If you only need path values, use path.

## Laws

- A `File` is its path and nothing more. Making one opens, reads and checks nothing: the file need not exist.
- `File.Path` is `Path` from path. Two files are equal, and hash equally, exactly when their paths are equal, so the rules of `Path`'s equality hold: code units are compared, with no normalization, case folding or separator folding.
