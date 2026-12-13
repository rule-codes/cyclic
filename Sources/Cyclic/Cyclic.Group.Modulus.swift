public import Cardinal

extension Cyclic::Cyclic.Group {

    public struct Modulus: Hashable, Sendable {

        public let value: Cardinal::Cardinal

        @inlinable
        public init(_ value: Cardinal::Cardinal) throws(Self.Error) {
            guard value.rawValue > 0 else { throw .zeroModulus }
            self.value = value
        }

        @inlinable
        public init(__unchecked value: Cardinal::Cardinal) {
            self.value = value
        }
    }
}

extension Cyclic::Cyclic.Group.Modulus {

    @inlinable
    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.value.rawValue == rhs.value.rawValue
    }
}

extension Cyclic::Cyclic.Group.Modulus {

    @inlinable
    public func hash(into hasher: inout Hasher) {
        hasher.combine(value.rawValue)
    }
}

extension Cyclic::Cyclic.Group.Modulus: Swift::CustomStringConvertible {

    public var description: String {
        var text = String()
        text.reserveCapacity(48)
        text += "Cyclic.Group.Modulus("
        text += value.description
        text += ")"
        return text
    }
}

#if Index
    extension Cyclic.Group.Modulus {

        @inlinable
        public init<Tag: ~Copyable & ~Escapable>(
            _ count: Index::Index<Tag>.Count
        ) throws(Self.Error) {
            try self.init(count.underlying)
        }

        @inlinable
        public init<Tag: ~Copyable & ~Escapable>(
            __unchecked count: Index::Index<Tag>.Count
        ) {
            self.init(__unchecked: count.underlying)
        }
    }
#endif
