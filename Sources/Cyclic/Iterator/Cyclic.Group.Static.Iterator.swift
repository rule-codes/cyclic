#if Iterator
    public import Cardinal
    public import Iterator
    internal import Ordinal

    extension Cyclic.Group.Static {

        public struct Iterator: Iterator::Iterator.`Protocol`, IteratorProtocol, Sendable {
            @usableFromInline
            var current: Ordinal

            @usableFromInline
            let bound: Cardinal

            @inlinable
            package init() {
                self.current = Ordinal(0)

                self.bound = Cardinal(UInt(modulus))
            }
        }
    }

    extension Cyclic.Group.Static.Iterator {
        @inlinable
        public mutating func next() -> Cyclic.Group.Static<modulus>.Element? {
            guard current.rawValue < bound.rawValue else { return nil }

            let element = Cyclic.Group.Static<modulus>.Element(__unchecked: current)
            current = Ordinal(current.rawValue + 1)
            return element
        }
    }

    @available(*, deprecated, message: "rewrite: Cyclic.Group.Static<$0>.Iterator")
    public typealias CyclicGroupIterator<let modulus: Int> =
        Cyclic.Group.Static<modulus>.Iterator

    @available(*, deprecated, message: "rewrite: Iterator.`Protocol`")
    public typealias CyclicScalarIteratorProtocol = Iterator::Iterator.`Protocol`
#endif
