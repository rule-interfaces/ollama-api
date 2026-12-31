public import HTTP
public import HTTP_Router_Interface
public import Ollama_Types

extension Ollama.Path.V1 {
    public struct Messages: Sendable {
        package let contract: OllamaContracts.API
    }
}

extension Ollama.Path.V1 {
    public var messages: Ollama.Path.V1.Messages { .init(contract: contract) }
}

extension Ollama.Path.V1.Messages {
    public func create(
        model: String,
        maxTokens: Int64,
        messages: [OllamaContracts.API.V1.Messages.Request.Create.Messages],
        system: OllamaContracts.API.V1.Messages.Request.Create.System? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        topK: Int64? = nil,
        stopSequences: [String]? = nil,
        tools: [OllamaContracts.API.V1.Messages.Request.Create.Tools]? = nil,
        thinking: OllamaContracts.API.V1.Messages.Request.Create.Thinking? = nil,
        outputConfig: OllamaContracts.API.V1.Messages.Request.Create.OutputConfig? = nil,
        anthropicVersion: String? = nil
    ) async throws(Ollama.Failure) -> Ollama.AnthropicMessagesResponse {
        try await self.contract.v1.messages.create(
            OllamaContracts.API.V1.Messages.Request.CreateHeaders(anthropicVersion: anthropicVersion),
            OllamaContracts.API.V1.Messages.Request.Create(
                model: model,
                maxTokens: maxTokens,
                messages: messages,
                system: system,
                temperature: temperature,
                topP: topP,
                topK: topK,
                stopSequences: stopSequences,
                tools: tools,
                thinking: thinking,
                outputConfig: outputConfig
            )
        )
    }

    public func createStream(
        model: String,
        maxTokens: Int64,
        messages: [OllamaContracts.API.V1.Messages.Request.Create.Messages],
        system: OllamaContracts.API.V1.Messages.Request.Create.System? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        topK: Int64? = nil,
        stopSequences: [String]? = nil,
        tools: [OllamaContracts.API.V1.Messages.Request.Create.Tools]? = nil,
        thinking: OllamaContracts.API.V1.Messages.Request.Create.Thinking? = nil,
        outputConfig: OllamaContracts.API.V1.Messages.Request.Create.OutputConfig? = nil,
        anthropicVersion: String? = nil
    ) async throws(Ollama.Failure) -> HTTP.Stream<Ollama.AnthropicMessagesStreamEvent, Ollama.Failure> {
        try await self.contract.v1.messages.createStream(
            OllamaContracts.API.V1.Messages.Request.CreateHeaders(anthropicVersion: anthropicVersion),
            OllamaContracts.API.V1.Messages.Request.Create(
                model: model,
                maxTokens: maxTokens,
                messages: messages,
                system: system,
                temperature: temperature,
                topP: topP,
                topK: topK,
                stopSequences: stopSequences,
                tools: tools,
                thinking: thinking,
                outputConfig: outputConfig
            )
        )
    }
}
