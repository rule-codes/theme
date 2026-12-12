#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Ordinal
    import Testing
    import Theme

    extension Allocations {
        @Test
        func `A theme from its ordinal makes no allocation`() {
            let ordinal: Ordinal = 1
            Self.record("Theme.init(_unchecked:ordinal:)", expected: 0) {
                Benchmark.consume(Theme(_unchecked: (), ordinal: ordinal))
            }
        }

        @Test
        func `Zipping two products makes no allocation`() {
            let a = Theme.Product(light: 1, dark: 2)
            let b = Theme.Product(light: 3.0, dark: 4.0)
            Self.record("Theme.Product.zip(_:_:)", expected: 0) {
                Benchmark.consume(Theme.Product<(Int, Double)>.zip(a, b))
            }
        }
    }
#endif
