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
        let residue = element.residue.rawValue % modulus.value.rawValue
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
            precondition(capacity.underlying.rawValue > 0, "Cyclic index capacity must be positive")
            let modulus = Modulus(__unchecked: capacity)
            let result = successor(Element(__unchecked: index), modulus: modulus)
            return Index::Index<Tag>(_unchecked: result.residue)
        }

        @inlinable
        public static func predecessor<Tag: ~Copyable & ~Escapable>(
            of index: Index::Index<Tag>,
            capacity: Index::Index<Tag>.Count
        ) -> Index::Index<Tag> {
            precondition(capacity.underlying.rawValue > 0, "Cyclic index capacity must be positive")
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
            precondition(capacity.underlying.rawValue > 0, "Cyclic index capacity must be positive")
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
            precondition(capacity.underlying.rawValue > 0, "Cyclic index capacity must be positive")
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

@usableFromInline
func __cyclicAdd(_ lhs: UInt, _ rhs: UInt, modulus: UInt) -> UInt {
    let lhs = lhs % modulus
    let rhs = rhs % modulus
    let remaining = modulus - lhs
    return rhs >= remaining ? rhs - remaining : lhs + rhs
}

@usableFromInline
func __cyclicSubtract(_ lhs: UInt, _ rhs: UInt, modulus: UInt) -> UInt {
    let lhs = lhs % modulus
    let rhs = rhs % modulus
    return lhs >= rhs ? lhs - rhs : modulus - (rhs - lhs)
}

#if Index
    extension Tagged::Tagged
    where Underlying == Ordinal::Ordinal, Tag: ~Copyable & ~Escapable {

        @available(*, deprecated, renamed: "Cyclic.Group")
        public enum Modular {

            @inlinable
            public static func successor(
                of index: Index::Index<Tag>,
                capacity: Index::Index<Tag>.Count
            ) -> Index::Index<Tag> {
                Cyclic::Cyclic.Group.successor(of: index, capacity: capacity)
            }

            @inlinable
            public static func predecessor(
                of index: Index::Index<Tag>,
                capacity: Index::Index<Tag>.Count
            ) -> Index::Index<Tag> {
                Cyclic::Cyclic.Group.predecessor(of: index, capacity: capacity)
            }

            @inlinable
            public static func advanced(
                _ index: Index::Index<Tag>,
                by offset: Index::Index<Tag>.Offset,
                capacity: Index::Index<Tag>.Count
            ) -> Index::Index<Tag> {
                Cyclic::Cyclic.Group.advanced(index, by: offset, capacity: capacity)
            }

            @inlinable
            public static func physical(
                forLogical logicalIndex: Index::Index<Tag>,
                head: Index::Index<Tag>,
                capacity: Index::Index<Tag>.Count
            ) -> Index::Index<Tag> {
                Cyclic::Cyclic.Group.physical(forLogical: logicalIndex, head: head, capacity: capacity)
            }
        }
    }
#endif
