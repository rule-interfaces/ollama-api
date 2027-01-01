#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Language_Model
    import Ollama
    import Ollama_Language_Model
    import Ollama_Test_Support
    import Testing

    extension Allocations {
        static let settings = Ollama.Settings(model: "llama-test", limit: 256)

        static let turn = Language.Model.Turn(instructions: "Answer briefly.", entries: [.person("What is a tarn?")])

        static let api = Ollama.API.answering()

        @Test
        func `a request holds its messages`() {
            Self.record("Ollama.Settings.request(_:)", expected: 1) {
                do throws(Language.Model.Error) {
                    Benchmark.consume(try Self.settings.request(Self.turn))
                } catch {
                    Issue.record(error)
                }
            }
        }

        @Test
        func `the bound of a turn is the length of its request written as JSON`() {
            Self.record("Ollama.Settings.bound(_:)", expected: 6) { Benchmark.consume(Self.settings.bound(Self.turn)) }
        }

        @Test
        func `a model holds its closures over the settings and the interface`() {
            Self.record("Ollama.Settings.model(over:)", expected: 2) { Benchmark.consume(Self.settings.model(over: Self.api)) }
            Self.record("Ollama.Settings.pieces(_:over:)", expected: 2) { Benchmark.consume(Self.settings.pieces(Self.turn, over: Self.api)) }
        }
    }
#endif
