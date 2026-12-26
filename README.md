# ollama-api

Ollama's API, for language models on one's own machine, as a typed interface.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/ollama-api", branch: "main")`
- `.product(name: "Ollama", package: "ollama-api")`
- `.product(name: "Ollama HTTP Client", package: "ollama-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Ollama Language Model", package: "ollama-api")`, which needs `traits: ["LanguageModel"]` on the `.package` line
- `.product(name: "Ollama Test Support", package: "ollama-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Ollama` (library)
- `Ollama HTTP Client` (library)
- `Ollama Language Model` (library)
- `Ollama Test Support` (library)

## Traits

- `HTTPClient`
- `LanguageModel`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Ollama

- `Ollama.API` (typealias)
- `Ollama.Key` (struct)
- `Ollama.Path` (struct)
- `Ollama.Path.Api` (struct)
- `Ollama.Path.Api.Balance` (struct)
- `Ollama.Path.Api.Blobs` (struct)
- `Ollama.Path.Api.Chat` (struct)
- `Ollama.Path.Api.Copy` (struct)
- `Ollama.Path.Api.Create` (struct)
- `Ollama.Path.Api.Delete` (struct)
- `Ollama.Path.Api.Digest` (struct)
- `Ollama.Path.Api.Embed` (struct)
- `Ollama.Path.Api.Generate` (struct)
- `Ollama.Path.Api.Ps` (struct)
- `Ollama.Path.Api.Pull` (struct)
- `Ollama.Path.Api.Push` (struct)
- `Ollama.Path.Api.Show` (struct)
- `Ollama.Path.Api.Tags` (struct)
- `Ollama.Path.Api.Usage` (struct)
- `Ollama.Path.Api.Version` (struct)
- `Ollama.Path.Api.WebFetch` (struct)
- `Ollama.Path.Api.WebSearch` (struct)
- `Ollama.Path.V1` (struct)
- `Ollama.Path.V1.Audio` (struct)
- `Ollama.Path.V1.Audio.Speech` (struct)
- `Ollama.Path.V1.Audio.Transcriptions` (struct)
- `Ollama.Path.V1.Audio.Translations` (struct)
- `Ollama.Path.V1.Chat` (struct)
- `Ollama.Path.V1.Chat.Completions` (struct)
- `Ollama.Path.V1.Completions` (struct)
- `Ollama.Path.V1.Embeddings` (struct)
- `Ollama.Path.V1.Messages` (struct)
- `Ollama.Path.V1.Model` (struct)
- `Ollama.Path.V1.Models` (struct)
- `Ollama.Path.V1.Responses` (struct)
- `Ollama.Path.V1.Systemone` (struct)
- `OllamaContracts` (enum)
- `OllamaContracts.API` (struct)
- `OllamaContracts.API.Api` (struct)
- `OllamaContracts.API.Api.Balance` (struct)
- `OllamaContracts.API.Api.Balance.Interface` (protocol)
- `OllamaContracts.API.Api.Blobs` (struct)
- `OllamaContracts.API.Api.Blobs.Interface` (protocol)
- `OllamaContracts.API.Api.Chat` (struct)
- `OllamaContracts.API.Api.Chat.CreateStream.Part` (typealias)
- `OllamaContracts.API.Api.Chat.Interface` (protocol)
- `OllamaContracts.API.Api.Chat.Request` (enum)
- `OllamaContracts.API.Api.Chat.Request.Create` (struct)
- `OllamaContracts.API.Api.Chat.Request.Create.Format` (enum)
- `OllamaContracts.API.Api.Chat.Request.Create.KeepAlive` (enum)
- `OllamaContracts.API.Api.Copy` (struct)
- `OllamaContracts.API.Api.Copy.Interface` (protocol)
- `OllamaContracts.API.Api.Copy.Request` (enum)
- `OllamaContracts.API.Api.Copy.Request.Create` (struct)
- `OllamaContracts.API.Api.Create` (struct)
- `OllamaContracts.API.Api.Create.CreateStream.Part` (typealias)
- `OllamaContracts.API.Api.Create.Interface` (protocol)
- `OllamaContracts.API.Api.Create.Request` (enum)
- `OllamaContracts.API.Api.Create.Request.Create` (struct)
- `OllamaContracts.API.Api.Create.Request.Create.License` (enum)
- `OllamaContracts.API.Api.Delete` (struct)
- `OllamaContracts.API.Api.Delete.Interface` (protocol)
- `OllamaContracts.API.Api.Delete.Request` (enum)
- `OllamaContracts.API.Api.Delete.Request.Delete` (struct)
- `OllamaContracts.API.Api.EmbedValue` (struct)
- `OllamaContracts.API.Api.EmbedValue.Interface` (protocol)
- `OllamaContracts.API.Api.EmbedValue.Request` (enum)
- `OllamaContracts.API.Api.EmbedValue.Request.Create` (struct)
- `OllamaContracts.API.Api.EmbedValue.Request.Create.Input` (enum)
- `OllamaContracts.API.Api.Generate` (struct)
- `OllamaContracts.API.Api.Generate.CreateStream.Part` (typealias)
- `OllamaContracts.API.Api.Generate.Interface` (protocol)
- `OllamaContracts.API.Api.Generate.Request` (enum)
- `OllamaContracts.API.Api.Generate.Request.Create` (struct)
- `OllamaContracts.API.Api.Generate.Request.Create.Format` (enum)
- `OllamaContracts.API.Api.Generate.Request.Create.KeepAlive` (enum)
- `OllamaContracts.API.Api.Interface` (protocol)
- `OllamaContracts.API.Api.Ps` (struct)
- `OllamaContracts.API.Api.Ps.Interface` (protocol)
- `OllamaContracts.API.Api.Pull` (struct)
- `OllamaContracts.API.Api.Pull.CreateStream.Part` (typealias)
- `OllamaContracts.API.Api.Pull.Interface` (protocol)
- `OllamaContracts.API.Api.Pull.Request` (enum)
- `OllamaContracts.API.Api.Pull.Request.Create` (struct)
- `OllamaContracts.API.Api.Push` (struct)
- `OllamaContracts.API.Api.Push.CreateStream.Part` (typealias)
- `OllamaContracts.API.Api.Push.Interface` (protocol)
- `OllamaContracts.API.Api.Push.Request` (enum)
- `OllamaContracts.API.Api.Push.Request.Create` (struct)
- `OllamaContracts.API.Api.Show` (struct)
- `OllamaContracts.API.Api.Show.Interface` (protocol)
- `OllamaContracts.API.Api.Show.Request` (enum)
- `OllamaContracts.API.Api.Show.Request.Create` (struct)
- `OllamaContracts.API.Api.Tags` (struct)
- `OllamaContracts.API.Api.Tags.Interface` (protocol)
- `OllamaContracts.API.Api.Usage` (struct)
- `OllamaContracts.API.Api.Usage.Interface` (protocol)
- `OllamaContracts.API.Api.Usage.Request` (enum)
- `OllamaContracts.API.Api.Usage.Request.GetQuery` (struct)
- `OllamaContracts.API.Api.Usage.Request.GetQuery.Range` (enum)
- `OllamaContracts.API.Api.Usage.Request.GetQuery.Scope` (enum)
- `OllamaContracts.API.Api.Version` (struct)
- `OllamaContracts.API.Api.Version.Interface` (protocol)
- `OllamaContracts.API.Api.WebFetch` (struct)
- `OllamaContracts.API.Api.WebFetch.Interface` (protocol)
- `OllamaContracts.API.Api.WebFetch.Request` (enum)
- `OllamaContracts.API.Api.WebFetch.Request.Create` (struct)
- `OllamaContracts.API.Api.WebSearch` (struct)
- `OllamaContracts.API.Api.WebSearch.Interface` (protocol)
- `OllamaContracts.API.Api.WebSearch.Request` (enum)
- `OllamaContracts.API.Api.WebSearch.Request.Create` (struct)
- `OllamaContracts.API.Interface` (protocol)
- `OllamaContracts.API.V1` (struct)
- `OllamaContracts.API.V1.Audio` (struct)
- `OllamaContracts.API.V1.Audio.Interface` (protocol)
- `OllamaContracts.API.V1.Audio.Speech` (struct)
- `OllamaContracts.API.V1.Audio.Speech.Interface` (protocol)
- `OllamaContracts.API.V1.Audio.Speech.Request` (enum)
- `OllamaContracts.API.V1.Audio.Speech.Request.Create` (struct)
- `OllamaContracts.API.V1.Audio.Speech.Request.Create.ResponseFormat` (enum)
- `OllamaContracts.API.V1.Audio.Speech.Request.Create.StreamFormat` (enum)
- `OllamaContracts.API.V1.Audio.Transcriptions` (struct)
- `OllamaContracts.API.V1.Audio.Transcriptions.CreateStream.Part` (typealias)
- `OllamaContracts.API.V1.Audio.Transcriptions.Interface` (protocol)
- `OllamaContracts.API.V1.Audio.Transcriptions.Reply` (enum)
- `OllamaContracts.API.V1.Audio.Transcriptions.Reply.Create` (enum)
- `OllamaContracts.API.V1.Audio.Transcriptions.Request` (enum)
- `OllamaContracts.API.V1.Audio.Transcriptions.Request.Create` (struct)
- `OllamaContracts.API.V1.Audio.Transcriptions.Request.Create.Values` (struct)
- `OllamaContracts.API.V1.Audio.Transcriptions.Request.Create.Values.ResponseFormat` (enum)
- `OllamaContracts.API.V1.Audio.Translations` (struct)
- `OllamaContracts.API.V1.Audio.Translations.CreateStream.Part` (typealias)
- `OllamaContracts.API.V1.Audio.Translations.Interface` (protocol)
- `OllamaContracts.API.V1.Audio.Translations.Reply` (enum)
- `OllamaContracts.API.V1.Audio.Translations.Reply.Create` (enum)
- `OllamaContracts.API.V1.Audio.Translations.Request` (enum)
- `OllamaContracts.API.V1.Audio.Translations.Request.Create` (struct)
- `OllamaContracts.API.V1.Audio.Translations.Request.Create.Values` (struct)
- `OllamaContracts.API.V1.Audio.Translations.Request.Create.Values.ResponseFormat` (enum)
- `OllamaContracts.API.V1.Chat` (struct)
- `OllamaContracts.API.V1.Chat.Completions` (struct)
- `OllamaContracts.API.V1.Chat.Completions.CreateStream.Part` (typealias)
- `OllamaContracts.API.V1.Chat.Completions.Interface` (protocol)
- `OllamaContracts.API.V1.Chat.Completions.Request` (enum)
- `OllamaContracts.API.V1.Chat.Completions.Request.Create` (struct)
- `OllamaContracts.API.V1.Chat.Completions.Request.Create.Messages` (struct)
- `OllamaContracts.API.V1.Chat.Completions.Request.Create.Messages.Content` (enum)
- `OllamaContracts.API.V1.Chat.Completions.Request.Create.Reasoning` (struct)
- `OllamaContracts.API.V1.Chat.Completions.Request.Create.ResponseFormat` (struct)
- `OllamaContracts.API.V1.Chat.Completions.Request.Create.ResponseFormat.JsonSchema` (struct)
- `OllamaContracts.API.V1.Chat.Completions.Request.Create.ResponseFormat.TypeValue` (enum)
- `OllamaContracts.API.V1.Chat.Completions.Request.Create.Stop` (enum)
- `OllamaContracts.API.V1.Chat.Completions.Request.Create.StreamOptions` (struct)
- `OllamaContracts.API.V1.Chat.Completions.Request.Create.Tools` (struct)
- `OllamaContracts.API.V1.Chat.Completions.Request.Create.Tools.TypeValue` (enum)
- `OllamaContracts.API.V1.Chat.Interface` (protocol)
- `OllamaContracts.API.V1.Completions` (struct)
- `OllamaContracts.API.V1.Completions.CreateStream.Part` (typealias)
- `OllamaContracts.API.V1.Completions.Interface` (protocol)
- `OllamaContracts.API.V1.Completions.Request` (enum)
- `OllamaContracts.API.V1.Completions.Request.Create` (struct)
- `OllamaContracts.API.V1.Completions.Request.Create.Stop` (enum)
- `OllamaContracts.API.V1.Completions.Request.Create.StreamOptions` (struct)
- `OllamaContracts.API.V1.Embeddings` (struct)
- `OllamaContracts.API.V1.Embeddings.Interface` (protocol)
- `OllamaContracts.API.V1.Embeddings.Request` (enum)
- `OllamaContracts.API.V1.Embeddings.Request.Create` (struct)
- `OllamaContracts.API.V1.Embeddings.Request.Create.EncodingFormat` (enum)
- `OllamaContracts.API.V1.Embeddings.Request.Create.Input` (enum)
- `OllamaContracts.API.V1.Interface` (protocol)
- `OllamaContracts.API.V1.Messages` (struct)
- `OllamaContracts.API.V1.Messages.CreateStream.Part` (typealias)
- `OllamaContracts.API.V1.Messages.Interface` (protocol)
- `OllamaContracts.API.V1.Messages.Request` (enum)
- `OllamaContracts.API.V1.Messages.Request.Create` (struct)
- `OllamaContracts.API.V1.Messages.Request.Create.Messages` (struct)
- `OllamaContracts.API.V1.Messages.Request.Create.Messages.Content` (enum)
- `OllamaContracts.API.V1.Messages.Request.Create.Messages.Role` (enum)
- `OllamaContracts.API.V1.Messages.Request.Create.OutputConfig` (struct)
- `OllamaContracts.API.V1.Messages.Request.Create.System` (enum)
- `OllamaContracts.API.V1.Messages.Request.Create.System.List` (struct)
- `OllamaContracts.API.V1.Messages.Request.Create.System.List.TypeValue` (enum)
- `OllamaContracts.API.V1.Messages.Request.Create.Thinking` (struct)
- `OllamaContracts.API.V1.Messages.Request.Create.Thinking.TypeValue` (enum)
- `OllamaContracts.API.V1.Messages.Request.Create.Tools` (struct)
- `OllamaContracts.API.V1.Messages.Request.CreateHeaders` (struct)
- `OllamaContracts.API.V1.Messages.Request.CreateHeaders.Values` (struct)
- `OllamaContracts.API.V1.Models` (struct)
- `OllamaContracts.API.V1.Models.Interface` (protocol)
- `OllamaContracts.API.V1.Responses` (struct)
- `OllamaContracts.API.V1.Responses.CreateStream.Part` (typealias)
- `OllamaContracts.API.V1.Responses.Interface` (protocol)
- `OllamaContracts.API.V1.Responses.Request` (enum)
- `OllamaContracts.API.V1.Responses.Request.Create` (struct)
- `OllamaContracts.API.V1.Responses.Request.Create.Input` (enum)
- `OllamaContracts.API.V1.Responses.Request.Create.Input.List` (enum)
- `OllamaContracts.API.V1.Responses.Request.Create.Input.List.OtherInputItem` (struct)
- `OllamaContracts.API.V1.Responses.Request.Create.Reasoning` (struct)
- `OllamaContracts.API.V1.Responses.Request.Create.Text` (struct)
- `OllamaContracts.API.V1.Responses.Request.Create.Text.Format` (struct)
- `OllamaContracts.API.V1.Responses.Request.Create.Tools` (struct)
- `OllamaContracts.API.V1.Responses.Request.Create.Truncation` (enum)
- `OllamaContracts.API.V1.Systemone` (struct)
- `OllamaContracts.API.V1.Systemone.Interface` (protocol)
- `OllamaContracts.API.V1.Systemone.Request` (enum)
- `OllamaContracts.API.V1.Systemone.Request.Create` (struct)
- `OllamaContracts.API.V1.Systemone.Request.Create.KeepAlive` (enum)
- `OllamaContracts.API.V1.Systemone.Request.Create.Questions` (enum)

### Ollama_Language_Model

- `Ollama.Settings` (struct)

### Ollama_Test_Support

- `OllamaContracts.API.Laws` (enum)

### Ollama_Types

- `Ollama` (enum)
- `Ollama.Alternatives` (struct)
- `Ollama.Alternatives.Buffer` (typealias)
- `Ollama.Alternatives.Failure` (typealias)
- `Ollama.Alternatives.Input` (typealias)
- `Ollama.AnthropicMessageInputBlock` (struct)
- `Ollama.AnthropicMessageInputBlock.Content` (enum)
- `Ollama.AnthropicMessageInputBlock.Source` (struct)
- `Ollama.AnthropicMessageInputBlock.Source.TypeValue` (enum)
- `Ollama.AnthropicMessagesResponse` (struct)
- `Ollama.AnthropicMessagesResponse.Content` (struct)
- `Ollama.AnthropicMessagesResponse.Role` (enum)
- `Ollama.AnthropicMessagesResponse.TypeValue` (enum)
- `Ollama.AnthropicMessagesResponse.Usage` (struct)
- `Ollama.AnthropicMessagesStreamEvent` (struct)
- `Ollama.AnthropicMessagesStreamEvent.Delta` (struct)
- `Ollama.AnthropicMessagesStreamEvent.Error` (struct)
- `Ollama.AnthropicMessagesStreamEvent.Usage` (struct)
- `Ollama.BalanceResponse` (struct)
- `Ollama.BalanceResponse.Included` (enum)
- `Ollama.BalanceResponse.Purchased` (struct)
- `Ollama.ChatMessage` (struct)
- `Ollama.ChatMessage.Role` (enum)
- `Ollama.ChatResponse` (struct)
- `Ollama.ChatResponse.Message` (struct)
- `Ollama.ChatStreamEvent` (struct)
- `Ollama.ChatStreamEvent.Message` (struct)
- `Ollama.EmbedResponse` (struct)
- `Ollama.Error` (struct)
- `Ollama.Failure` (enum)
- `Ollama.Failure.Refusal` (struct)
- `Ollama.Failure.Refusal.Body` (typealias)
- `Ollama.Failure.Refusal.Buffer` (typealias)
- `Ollama.Failure.Refusal.Failure` (typealias)
- `Ollama.Failure.Refusal.Input` (typealias)
- `Ollama.Failure.Refusal.Output` (typealias)
- `Ollama.GenerateResponse` (struct)
- `Ollama.GenerateStreamEvent` (struct)
- `Ollama.IncludedBalance` (struct)
- `Ollama.IncludedBalance.Period` (struct)
- `Ollama.LegacyBalanceLimit` (struct)
- `Ollama.LegacyIncludedBalance` (struct)
- `Ollama.ListResponse` (struct)
- `Ollama.Logprob` (struct)
- `Ollama.ModelOptions` (struct)
- `Ollama.ModelOptions.Stop` (enum)
- `Ollama.ModelSummary` (struct)
- `Ollama.ModelSummary.Details` (struct)
- `Ollama.OpenAIAudioTextResponse` (struct)
- `Ollama.OpenAIAudioVerboseTextResponse` (struct)
- `Ollama.OpenAIAudioVerboseTextResponse.Segments` (struct)
- `Ollama.OpenAIAudioVerboseTextResponse.Task` (enum)
- `Ollama.OpenAIChatCompletionChunk` (struct)
- `Ollama.OpenAIChatCompletionChunk.Choices` (struct)
- `Ollama.OpenAIChatCompletionChunk.Choices.Delta` (struct)
- `Ollama.OpenAIChatCompletionResponse` (struct)
- `Ollama.OpenAIChatCompletionResponse.Choices` (struct)
- `Ollama.OpenAIChatCompletionResponse.Choices.Message` (struct)
- `Ollama.OpenAIChatCompletionResponse.Choices.Message.Role` (enum)
- `Ollama.OpenAIChatCompletionResponse.Object` (enum)
- `Ollama.OpenAIChatContentPart` (struct)
- `Ollama.OpenAIChatContentPart.ImageUrl` (enum)
- `Ollama.OpenAIChatContentPart.ImageUrl.Object` (struct)
- `Ollama.OpenAIChatContentPart.InputAudio` (struct)
- `Ollama.OpenAIChatToolCall` (struct)
- `Ollama.OpenAIChatToolCall.Function` (struct)
- `Ollama.OpenAIEmbeddingList` (struct)
- `Ollama.OpenAIEmbeddingList.Data` (struct)
- `Ollama.OpenAIEmbeddingList.Data.Embedding` (enum)
- `Ollama.OpenAIEmbeddingList.Data.Object` (enum)
- `Ollama.OpenAIEmbeddingList.Object` (enum)
- `Ollama.OpenAIEmbeddingList.Usage` (struct)
- `Ollama.OpenAIGenerationFunction` (struct)
- `Ollama.OpenAIGenerationUsage` (struct)
- `Ollama.OpenAIGenerationUsage.PromptTokensDetails` (struct)
- `Ollama.OpenAIModel` (struct)
- `Ollama.OpenAIModel.Object` (enum)
- `Ollama.OpenAIModelList` (struct)
- `Ollama.OpenAIModelList.Object` (enum)
- `Ollama.OpenAIResponsesFunctionCall` (struct)
- `Ollama.OpenAIResponsesFunctionCall.TypeValue` (enum)
- `Ollama.OpenAIResponsesFunctionCallOutput` (struct)
- `Ollama.OpenAIResponsesFunctionCallOutput.Output` (enum)
- `Ollama.OpenAIResponsesFunctionCallOutput.Output.List` (struct)
- `Ollama.OpenAIResponsesFunctionCallOutput.TypeValue` (enum)
- `Ollama.OpenAIResponsesInputMessage` (struct)
- `Ollama.OpenAIResponsesInputMessage.Content` (enum)
- `Ollama.OpenAIResponsesResponse` (struct)
- `Ollama.OpenAIResponsesResponse.Error` (struct)
- `Ollama.OpenAIResponsesResponse.IncompleteDetails` (struct)
- `Ollama.OpenAIResponsesResponse.Object` (enum)
- `Ollama.OpenAIResponsesResponse.Output` (struct)
- `Ollama.OpenAIResponsesResponse.Output.Content` (struct)
- `Ollama.OpenAIResponsesResponse.Output.Summary` (struct)
- `Ollama.OpenAIResponsesResponse.Usage` (struct)
- `Ollama.OpenAIResponsesResponse.Usage.InputTokensDetails` (struct)
- `Ollama.OpenAIResponsesResponse.Usage.OutputTokensDetails` (struct)
- `Ollama.OpenAIResponsesStreamEvent` (struct)
- `Ollama.OpenAITextCompletionChunk` (struct)
- `Ollama.OpenAITextCompletionChunk.Choices` (struct)
- `Ollama.OpenAITextCompletionResponse` (struct)
- `Ollama.OpenAITextCompletionResponse.Choices` (struct)
- `Ollama.OpenAITextCompletionResponse.Object` (enum)
- `Ollama.OpenAITranscriptionStreamEvent` (struct)
- `Ollama.Ps` (struct)
- `Ollama.PsResponse` (struct)
- `Ollama.ShowResponse` (struct)
- `Ollama.StatusEvent` (struct)
- `Ollama.StatusResponse` (struct)
- `Ollama.SystemOneChoiceAnswer` (struct)
- `Ollama.SystemOneChoiceAnswer.TypeValue` (enum)
- `Ollama.SystemOneChoiceQuestion` (struct)
- `Ollama.SystemOneChoiceQuestion.TypeValue` (enum)
- `Ollama.SystemOneContent` (enum)
- `Ollama.SystemOneNoulAnswer` (struct)
- `Ollama.SystemOneNoulAnswer.TypeValue` (enum)
- `Ollama.SystemOneNoulQuestion` (struct)
- `Ollama.SystemOneNoulQuestion.Criteria` (struct)
- `Ollama.SystemOneNoulQuestion.TypeValue` (enum)
- `Ollama.SystemOneResponse` (struct)
- `Ollama.SystemOneResponse.Answers` (enum)
- `Ollama.SystemOneResponse.Usage` (struct)
- `Ollama.SystemOneScoreAnswer` (struct)
- `Ollama.SystemOneScoreAnswer.TypeValue` (enum)
- `Ollama.SystemOneScoreQuestion` (struct)
- `Ollama.SystemOneScoreQuestion.TypeValue` (enum)
- `Ollama.ThinkValue` (enum)
- `Ollama.Thinking` (struct)
- `Ollama.Thinking.Default` (enum)
- `Ollama.Thinking.Values` (enum)
- `Ollama.TokenLogprob` (struct)
- `Ollama.ToolCall` (struct)
- `Ollama.ToolCall.Function` (struct)
- `Ollama.ToolDefinition` (struct)
- `Ollama.ToolDefinition.Function` (struct)
- `Ollama.ToolDefinition.TypeValue` (enum)
- `Ollama.UsageBucket` (struct)
- `Ollama.UsageGroup` (struct)
- `Ollama.UsageMetrics` (struct)
- `Ollama.UsageResponse` (struct)
- `Ollama.UsageResponse.Granularity` (enum)
- `Ollama.UsageResponse.Range` (enum)
- `Ollama.UsageResponse.Scope` (enum)
- `Ollama.UsageSummary` (struct)
- `Ollama.VersionResponse` (struct)
- `Ollama.WebFetchResponse` (struct)
- `Ollama.WebSearchResponse` (struct)
- `Ollama.WebSearchResult` (struct)

## Operations

### `OllamaContracts.API.Api.Balance`

- `get()`: `GET https://ollama.com/api/balance`

### `OllamaContracts.API.Api.Blobs`

- `update(digest:_:)`: `POST /api/blobs/{digest}`
- `head(digest:)`: `HEAD /api/blobs/{digest}`

### `OllamaContracts.API.Api.Chat`

- `createStream(_:)`: `POST /api/chat`
- `create(_:)`: `POST /api/chat`

### `OllamaContracts.API.Api.Copy`

- `create(_:)`: `POST /api/copy`

### `OllamaContracts.API.Api.Create`

- `createStream(_:)`: `POST /api/create`
- `create(_:)`: `POST /api/create`

### `OllamaContracts.API.Api.Delete`

- `delete(_:)`: `DELETE /api/delete`

### `OllamaContracts.API.Api.EmbedValue`

- `create(_:)`: `POST /api/embed`

### `OllamaContracts.API.Api.Generate`

- `createStream(_:)`: `POST /api/generate`
- `create(_:)`: `POST /api/generate`

### `OllamaContracts.API.Api.Ps`

- `get()`: `GET /api/ps`

### `OllamaContracts.API.Api.Pull`

- `createStream(_:)`: `POST /api/pull`
- `create(_:)`: `POST /api/pull`

### `OllamaContracts.API.Api.Push`

- `createStream(_:)`: `POST /api/push`
- `create(_:)`: `POST /api/push`

### `OllamaContracts.API.Api.Show`

- `create(_:)`: `POST /api/show`

### `OllamaContracts.API.Api.Tags`

- `get()`: `GET /api/tags`

### `OllamaContracts.API.Api.Usage`

- `get(_:)`: `GET https://ollama.com/api/usage`

### `OllamaContracts.API.Api.Version`

- `get()`: `GET /api/version`

### `OllamaContracts.API.Api.WebFetch`

- `create(_:)`: `POST https://ollama.com/api/web_fetch`

### `OllamaContracts.API.Api.WebSearch`

- `create(_:)`: `POST https://ollama.com/api/web_search`

### `OllamaContracts.API.V1.Audio.Speech`

- `create(_:)`: `POST /v1/audio/speech`

### `OllamaContracts.API.V1.Audio.Transcriptions`

- `createStream(_:)`: `POST /v1/audio/transcriptions`
- `create(_:)`: `POST /v1/audio/transcriptions`

### `OllamaContracts.API.V1.Audio.Translations`

- `createStream(_:)`: `POST /v1/audio/translations`
- `create(_:)`: `POST /v1/audio/translations`

### `OllamaContracts.API.V1.Chat.Completions`

- `createStream(_:)`: `POST /v1/chat/completions`
- `create(_:)`: `POST /v1/chat/completions`

### `OllamaContracts.API.V1.Completions`

- `createStream(_:)`: `POST /v1/completions`
- `create(_:)`: `POST /v1/completions`

### `OllamaContracts.API.V1.Embeddings`

- `create(_:)`: `POST /v1/embeddings`

### `OllamaContracts.API.V1.Messages`

- `createStream(_:_:)`: `POST /v1/messages`
- `create(_:_:)`: `POST /v1/messages`

### `OllamaContracts.API.V1.Models`

- `list()`: `GET /v1/models`
- `get(model:)`: `GET /v1/models/{model}`

### `OllamaContracts.API.V1.Responses`

- `createStream(_:)`: `POST /v1/responses`
- `create(_:)`: `POST /v1/responses`

### `OllamaContracts.API.V1.Systemone`

- `create(_:)`: `POST /v1/systemone`

## Laws

- `Ollama.API.Laws.reads(_:)`

## Notice

`Tests/Fixtures/openapi.yaml` is Ollama's description and keeps its own licence, MIT (`Tests/Fixtures/LICENSE-MIT`, with `Tests/Fixtures/NOTICE.md`). The generated sources are written from it, with the corrections in `Tests/Fixtures/profile.json`; the part types of the `/v1` streams are stated there from Ollama's source. Our AGPL and commercial licence cover only what we add.
