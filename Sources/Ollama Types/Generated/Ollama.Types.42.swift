public import JSON
public import JSON_Macros

extension Ollama {
    @Coded(keys: .snake)
    public struct WebSearchResponse: Hashable, Sendable, JSON.Coded {
        public var results: [Ollama.WebSearchResult]?

        public init(results: [Ollama.WebSearchResult]? = nil) {
            self.results = results
        }
    }
}
