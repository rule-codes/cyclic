public import Cardinal
public import Ordinal

extension Cyclic::Cyclic.Group {

    public struct Element: Hashable, Comparable, Sendable {

        public let residue: Ordinal::Ordinal

        @inlinable
        public init(_ residue: Ordinal::Ordinal, modulus: Modulus) {
            self.residue = Ordinal::Ordinal(
                __cyclicReduce(residue.rawValue, modulus: modulus.value.rawValue)
            )
        }

        @inlinable
        public init(__unchecked residue: Ordinal::Ordinal) {
            self.residue = residue
        }

    }
}

extension Cyclic::Cyclic.Group.Element {

    @inlinable
    public static var zero: Self { Self(__unchecked: .zero) }

    @inlinable
    public static var one: Self { Self(__unchecked: Ordinal::Ordinal(1 as UInt)) }
}

extension Cyclic::Cyclic.Group.Element {

    @inlinable
    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.residue == rhs.residue
    }
}

extension Cyclic::Cyclic.Group.Element {

    @inlinable
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.residue < rhs.residue
    }
}

extension Cyclic::Cyclic.Group.Element {

    @inlinable
    public func hash(into hasher: inout Hasher) {
        hasher.combine(residue.rawValue)
    }
}

extension Cyclic::Cyclic.Group.Element: Swift::CustomStringConvertible {

    public var description: String {
        var text = String()
        text.reserveCapacity(48)
        text += "Cyclic.Group.Element("
        text += residue.description
        text += ")"
        return text
    }
}

#if Index
    extension Cyclic.Group.Element {

        @inlinable
        public init<Tag: ~Copyable & ~Escapable>(
            __unchecked index: Index::Index<Tag>
        ) {
            self.init(__unchecked: index.underlying)
        }
    }
#endif
