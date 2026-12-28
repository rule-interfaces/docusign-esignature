import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreditCardTypes: Hashable, Sendable, JSON.Coded {
        @Named("cardTypes")
        public var cardTypes: [String]?

        public init(cardTypes: [String]? = nil) {
            self.cardTypes = cardTypes
        }
    }
}
