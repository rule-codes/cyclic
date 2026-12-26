public import Cardinal
public import Ordinal

extension Cyclic::Cyclic.Group.Static {

    public struct Element: Hashable, Comparable, Sendable {

        public let position: Ordinal::Ordinal

        @inlinable
        public init(_ position: Ordinal::Ordinal) throws(Self.Error) {
            guard modulus > 0 else { throw .invalidModulus }
            guard position.rawValue < Self.order.rawValue else {
                throw .outOfBounds(position)
            }
            self.position = position
        }

        @inlinable
        public init(__unchecked position: Ordinal::Ordinal) {
            self.position = position
        }

        @inlinable
        public init(wrapping position: Ordinal::Ordinal) throws(Self.Error) {
            let order = Self.order.rawValue
            guard order > 0 else { throw .invalidModulus }
            self.position = Ordinal::Ordinal(position.rawValue % order)
        }

    }
}

extension Cyclic::Cyclic.Group.Static.Element {

    @inlinable
    public static var order: Cardinal::Cardinal {
        Cardinal::Cardinal(UInt(clamping: modulus))
    }
}

extension Cyclic::Cyclic.Group.Static.Element {

    @inlinable
    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.position == rhs.position
    }
}

extension Cyclic::Cyclic.Group.Static.Element {

    @inlinable
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.position < rhs.position
    }
}

extension Cyclic::Cyclic.Group.Static.Element {

    @inlinable
    public func hash(into hasher: inout Hasher) {
        hasher.combine(position.rawValue)
    }
}

extension Cyclic::Cyclic.Group.Static.Element: Swift::CustomStringConvertible {

    public var description: String {
        var text = String()
        text.reserveCapacity(64)
        text += "Cyclic.Group.Static<"
        text += modulus.description
        text += ">.Element("
        text += position.description
        text += ")"
        return text
    }
}

extension Cyclic::Cyclic.Group.Static.Element {

    @inlinable
    public static var zero: Self { Self(__unchecked: .zero) }

    @inlinable
    public static var one: Self {
        Self(__unchecked: modulus > 1 ? Ordinal::Ordinal(1 as UInt) : .zero)
    }
}

extension Cyclic::Cyclic.Group.Static.Element {

    @inlinable
    public static func + (lhs: Self, rhs: Self) -> Self {
        let reduced = __cyclicAdd(
            lhs.position.rawValue,
            rhs.position.rawValue,
            modulus: Self.order.rawValue
        )
        return Self(__unchecked: Ordinal::Ordinal(reduced))
    }

    @inlinable
    public static func - (lhs: Self, rhs: Self) -> Self {
        let reduced = __cyclicSubtract(
            lhs.position.rawValue,
            rhs.position.rawValue,
            modulus: Self.order.rawValue
        )
        return Self(__unchecked: Ordinal::Ordinal(reduced))
    }

    @inlinable
    public static func += (lhs: inout Self, rhs: Self) {
        lhs = lhs + rhs
    }

    @inlinable
    public static func -= (lhs: inout Self, rhs: Self) {
        lhs = lhs - rhs
    }
}

extension Cyclic::Cyclic.Group.Static.Element {

    @inlinable
    public var inverse: Self {
        let order = Self.order.rawValue
        let residue = __cyclicReduce(position.rawValue, modulus: order)
        if residue == 0 { return Self(__unchecked: .zero) }
        return Self(__unchecked: Ordinal::Ordinal(order &- residue))
    }
}
