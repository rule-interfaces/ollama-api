#if LanguageModel
    import Async_Sequence
    import Language_Model
    import Ollama

    extension Ollama.Settings {
        struct Reader {
            var events: Async.Sequence.Witness<Ollama.ChatStreamEvent, Ollama.Failure>.Iterator
            var uses = 0

            init(_ events: Async.Sequence.Witness<Ollama.ChatStreamEvent, Ollama.Failure>) {
                self.events = events.makeAsyncIterator()
            }
        }
    }

    extension Ollama.Settings.Reader {
        mutating func next() async throws(Language.Model.Error) -> Language.Model.Reply? {
            while let event = try await event() {
                let piece = Ollama.Settings.piece(event, after: uses)
                uses += piece.uses.count
                if !piece.text.isEmpty || !piece.uses.isEmpty || piece.tokens != nil { return piece }
            }
            return nil
        }

        private mutating func event() async throws(Language.Model.Error) -> Ollama.ChatStreamEvent? {
            do throws(Ollama.Failure) {
                return try await events.next()
            } catch {
                throw Ollama.Settings.failure(error)
            }
        }
    }
#endif
