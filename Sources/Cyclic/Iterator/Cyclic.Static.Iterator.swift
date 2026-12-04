#if Iterator
    public import Cardinal
    public import Iterator
    internal import Ordinal

    extension Cyclic.Static {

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

    extension Cyclic.Static.Iterator {
        @inlinable
        public mutating func next() -> Cyclic.Static<modulus>.Element? {
            guard current.rawValue < bound.rawValue else { return nil }

            let element = Cyclic.Static<modulus>.Element(__unchecked: current)
            current = Ordinal(current.rawValue + 1)
            return element
        }
    }
#endif
