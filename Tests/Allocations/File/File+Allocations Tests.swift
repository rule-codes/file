#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import File
    import Path
    import Testing

    extension Allocations {

        // CEILING: A file holds its path: making one allocates nothing.
        @Test
        func `File.init(_:) holds its path`() {
            let path: File.Path = "/usr/local/bin"
            Self.record("File.init(_:)", expected: 0) {
                Benchmark.consume(File(path))
            }
        }

        // CEILING: A description is a string that owns its text: one allocation.
        @Test
        func `File.description makes a string`() {
            let file = File("/usr/local/bin")
            Self.record("File.description", expected: 1) {
                Benchmark.consume(file.description)
            }
        }

        // CEILING: A debug description quotes the path text and joins it with the type name: three allocations.
        @Test
        func `File.debugDescription makes a string`() {
            let file = File("/usr/local/bin")
            Self.record("File.debugDescription", expected: 3) {
                Benchmark.consume(file.debugDescription)
            }
        }
    }
#endif
