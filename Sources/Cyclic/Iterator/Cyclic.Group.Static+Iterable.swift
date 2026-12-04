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
        public var underestimatedCount: Int { Self.modulus }
    }

    extension Cyclic.Group.Static {

        @inlinable
        public static var count: Cardinal {

            Cardinal(UInt(modulus))
        }
    }

    @available(*, deprecated, message: "rewrite: Iterator.Materializing<Cyclic.Group.Static<$0>.Iterator>")
    public typealias CyclicMaterializingIterator<let modulus: Int> =
        Iterator::Iterator.Materializing<Cyclic.Group.Static<modulus>.Iterator>
#endif
