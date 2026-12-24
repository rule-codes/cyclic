public import Cardinal
public import Ordinal

#if Index
    public import Index
    public import Tagged
#endif

extension Cyclic {

    public enum Group {}
}

extension Cyclic::Cyclic.Group {

    @inlinable
    public static func successor(_ element: Element, modulus: Modulus) -> Element {
        let reduced = __cyclicAdd(
            element.residue.rawValue,
            1,
            modulus: modulus.value.rawValue
        )
        return Element(__unchecked: Ordinal::Ordinal(reduced))
    }

    @inlinable
    public static func predecessor(_ element: Element, modulus: Modulus) -> Element {

        let reduced = __cyclicSubtract(
            element.residue.rawValue,
            1,
            modulus: modulus.value.rawValue
        )
        return Element(__unchecked: Ordinal::Ordinal(reduced))
    }

    @inlinable
    public static func add(_ lhs: Element, _ rhs: Element, modulus: Modulus) -> Element {
        let reduced = __cyclicAdd(
            lhs.residue.rawValue,
            rhs.residue.rawValue,
            modulus: modulus.value.rawValue
        )
        return Element(__unchecked: Ordinal::Ordinal(reduced))
    }

    @inlinable
    public static func subtract(_ lhs: Element, _ rhs: Element, modulus: Modulus) -> Element {

        let reduced = __cyclicSubtract(
            lhs.residue.rawValue,
            rhs.residue.rawValue,
            modulus: modulus.value.rawValue
        )
        return Element(__unchecked: Ordinal::Ordinal(reduced))
    }

    @inlinable
    public static func inverse(_ element: Element, modulus: Modulus) -> Element {
        let residue = __cyclicReduce(element.residue.rawValue, modulus: modulus.value.rawValue)
        if residue == 0 { return Element(__unchecked: .zero) }
        return Element(
            __unchecked: Ordinal::Ordinal(
                modulus.value.rawValue - residue
            )
        )
    }
}

#if Index
    extension Cyclic.Group {

        @inlinable
        public static func successor<Tag: ~Copyable & ~Escapable>(
            of index: Index::Index<Tag>,
            capacity: Index::Index<Tag>.Count
        ) -> Index::Index<Tag> {
            precondition(capacity.underlying.rawValue > 0)
            let modulus = Modulus(__unchecked: capacity)
            let result = successor(Element(__unchecked: index), modulus: modulus)
            return Index::Index<Tag>(_unchecked: result.residue)
        }

        @inlinable
        public static func predecessor<Tag: ~Copyable & ~Escapable>(
            of index: Index::Index<Tag>,
            capacity: Index::Index<Tag>.Count
        ) -> Index::Index<Tag> {
            precondition(capacity.underlying.rawValue > 0)
            let modulus = Modulus(__unchecked: capacity)
            let result = predecessor(Element(__unchecked: index), modulus: modulus)
            return Index::Index<Tag>(_unchecked: result.residue)
        }

        @inlinable
        public static func advanced<Tag: ~Copyable & ~Escapable>(
            _ index: Index::Index<Tag>,
            by offset: Index::Index<Tag>.Offset,
            capacity: Index::Index<Tag>.Count
        ) -> Index::Index<Tag> {
            precondition(capacity.underlying.rawValue > 0)
            let modulus = Modulus(__unchecked: capacity)
            let result = advanced(Element(__unchecked: index), by: offset, modulus: modulus)
            return Index::Index<Tag>(_unchecked: result.residue)
        }

        @inlinable
        public static func physical<Tag: ~Copyable & ~Escapable>(
            forLogical logicalIndex: Index::Index<Tag>,
            head: Index::Index<Tag>,
            capacity: Index::Index<Tag>.Count
        ) -> Index::Index<Tag> {
            precondition(capacity.underlying.rawValue > 0)
            let modulus = Modulus(__unchecked: capacity)
            let result = add(
                Element(__unchecked: head),
                Element(__unchecked: logicalIndex),
                modulus: modulus
            )
            return Index::Index<Tag>(_unchecked: result.residue)
        }
    }
#endif

@inlinable
func __cyclicReduce(_ value: UInt, modulus: UInt) -> UInt {
    value < modulus ? value : value % modulus
}

@inlinable
func __cyclicAdd(_ lhs: UInt, _ rhs: UInt, modulus: UInt) -> UInt {
    let lhs = __cyclicReduce(lhs, modulus: modulus)
    let rhs = __cyclicReduce(rhs, modulus: modulus)
    let remaining = modulus - lhs
    return rhs >= remaining ? rhs - remaining : lhs + rhs
}

@inlinable
func __cyclicSubtract(_ lhs: UInt, _ rhs: UInt, modulus: UInt) -> UInt {
    let lhs = __cyclicReduce(lhs, modulus: modulus)
    let rhs = __cyclicReduce(rhs, modulus: modulus)
    return lhs >= rhs ? lhs - rhs : modulus - (rhs - lhs)
}

#if Index
    extension Cyclic.Group {

        @inlinable
        public static func advanced<Tag: ~Copyable & ~Escapable>(
            _ element: Element,
            by offset: Index::Index<Tag>.Offset,
            modulus: Modulus
        ) -> Element {
            precondition(modulus.value.rawValue > 0)
            let difference = offset.underlying
            let distance = __cyclicReduce(
                difference.magnitude.value.rawValue,
                modulus: modulus.value.rawValue
            )
            let displacement = Element(
                __unchecked: Ordinal::Ordinal(distance)
            )

            return difference.polarity == .negative
                ? subtract(element, displacement, modulus: modulus)
                : add(element, displacement, modulus: modulus)
        }
    }
#endif
