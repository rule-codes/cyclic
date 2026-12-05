#if Index
    #if os(macOS)
        import Diagnostic_Test_Support
        import Foundation
        import Testing

        enum `Compiler Tests` {}

        extension `Compiler Tests` {
            @Suite struct `Modular arithmetic requires matching domains` {
                @Test(arguments: ["MATCHING", "MISMATCH_OFFSET", "MISMATCH_CAPACITY"])
                func `the compiler checks both offset and capacity domains`(
                    configuration: String
                ) throws {
                    let products = try Compiler.Products(holding: "Cyclic", above: Bundle.module)
                    let source = try #require(Bundle.module.resourceURL)
                        .appendingPathComponent("Fixtures/Modular domains.swift")
                    let run = try Compiler.run(
                        [
                            "-typecheck", "-swift-version", "6",
                            "-enable-experimental-feature", "Lifetimes",
                            "-module-name", "Client",
                        ] + products.search + ["-D", configuration, source.path],
                        timeout: .seconds(60)
                    )
                    let mismatched = configuration != "MATCHING"
                    #expect(run.rejected == mismatched && !run.signalled, "\(run.output)")
                    if mismatched {
                        #expect(run.output.contains("First") && run.output.contains("Second"))
                    }
                    #expect(run.resolved, "\(run.output)")
                }
            }
        }
    #endif
#endif
