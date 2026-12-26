#if Iterator
    public import Cardinal
    public import Iterator

    extension Cyclic.Group.Static: Iterable {

        @_implements(Iterable,Iterator)
        public typealias IterableIterator = Iterator::Iterator.Materializing<Self.Iterator>

        @inlinable
        @_lifetime(borrow self)
        @_implements(Iterable,makeIterator())
        public borrowing func iterableMakeIterator()
            -> Iterator::Iterator.Materializing<Self.Iterator>
        {
            Iterator::Iterator.Materializing<Self.Iterator>(Self.Iterator())
        }

        @inlinable
        public func makeIterator() -> Iterator {
            Iterator()
        }
    }

    extension Cyclic.Group.Static: Swift::Sequence {

        @inlinable
        public var underestimatedCount: Int { Swift::max(0, Self.modulus) }
    }

    extension Cyclic.Group.Static {

        @inlinable
        public static var count: Cardinal { Element.order }
    }
#endif
