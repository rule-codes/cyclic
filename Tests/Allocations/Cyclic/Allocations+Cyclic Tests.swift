#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cardinal
    import Cyclic
    import Index
    import Iterator
    import Ordinal
    import Tagged
    import Testing

    private enum Slot {}

    private typealias Five = Cyclic.Group.Static<5>

    extension Allocations {
        @Test
        func `Cyclic Group Element init modulus by hand`() throws(Cyclic.Group.Modulus.Error) {
            let residue = Ordinal(UInt(7))
            let modulus = try Cyclic.Group.Modulus(Cardinal(UInt(5)))
            Self.record("Cyclic.Group.Element.init(_:modulus:)", expected: 0) {
                Benchmark.consume(Cyclic.Group.Element(residue, modulus: modulus))
            }
        }

        @Test
        func `Cyclic Group successor by hand`() throws(Cyclic.Group.Modulus.Error) {
            let element = Cyclic.Group.Element(__unchecked: Ordinal(UInt(4)))
            let modulus = try Cyclic.Group.Modulus(Cardinal(UInt(5)))
            Self.record("Cyclic.Group.successor(_:modulus:)", expected: 0) {
                Benchmark.consume(Cyclic.Group.successor(element, modulus: modulus))
            }
        }

        @Test
        func `Cyclic Group predecessor by hand`() throws(Cyclic.Group.Modulus.Error) {
            let element = Cyclic.Group.Element(__unchecked: Ordinal(UInt(0)))
            let modulus = try Cyclic.Group.Modulus(Cardinal(UInt(5)))
            Self.record("Cyclic.Group.predecessor(_:modulus:)", expected: 0) {
                Benchmark.consume(Cyclic.Group.predecessor(element, modulus: modulus))
            }
        }

        @Test
        func `Cyclic Group add by hand`() throws(Cyclic.Group.Modulus.Error) {
            let lhs = Cyclic.Group.Element(__unchecked: Ordinal(UInt(3)))
            let rhs = Cyclic.Group.Element(__unchecked: Ordinal(UInt(4)))
            let modulus = try Cyclic.Group.Modulus(Cardinal(UInt(5)))
            Self.record("Cyclic.Group.add(_:_:modulus:)", expected: 0) {
                Benchmark.consume(Cyclic.Group.add(lhs, rhs, modulus: modulus))
            }
        }

        @Test
        func `Cyclic Group subtract by hand`() throws(Cyclic.Group.Modulus.Error) {
            let lhs = Cyclic.Group.Element(__unchecked: Ordinal(UInt(1)))
            let rhs = Cyclic.Group.Element(__unchecked: Ordinal(UInt(3)))
            let modulus = try Cyclic.Group.Modulus(Cardinal(UInt(5)))
            Self.record("Cyclic.Group.subtract(_:_:modulus:)", expected: 0) {
                Benchmark.consume(Cyclic.Group.subtract(lhs, rhs, modulus: modulus))
            }
        }

        @Test
        func `Cyclic Group inverse by hand`() throws(Cyclic.Group.Modulus.Error) {
            let element = Cyclic.Group.Element(__unchecked: Ordinal(UInt(2)))
            let modulus = try Cyclic.Group.Modulus(Cardinal(UInt(5)))
            Self.record("Cyclic.Group.inverse(_:modulus:)", expected: 0) {
                Benchmark.consume(Cyclic.Group.inverse(element, modulus: modulus))
            }
        }

        @Test
        func `Cyclic Group advanced by offset and modulus by hand`() throws(Cyclic.Group.Modulus.Error) {
            let element = Cyclic.Group.Element(__unchecked: Ordinal(UInt(2)))
            let offset = Index<Slot>.Offset(exactly: -3)
            let modulus = try Cyclic.Group.Modulus(Cardinal(UInt(5)))
            Self.record("Cyclic.Group.advanced(_: Element, by: Index::Index<Tag>.Offset, modulus: Modulus)", expected: 0) {
                Benchmark.consume(Cyclic.Group.advanced(element, by: offset, modulus: modulus))
            }
        }
    }

    extension Allocations {
        @Test
        func `Cyclic Group Element init from Index by hand`() {
            let index: Index<Slot> = 2
            Self.record("Cyclic.Group.Element.init(__unchecked: Index::Index<Tag>)", expected: 0) {
                Benchmark.consume(Cyclic.Group.Element(__unchecked: index))
            }
        }

        @Test
        func `Cyclic Group successor of index by hand`() throws(Cyclic.Group.Modulus.Error) {
            let index: Index<Slot> = 4
            let modulus = try Index<Slot>.Count(Cardinal(UInt(5))).map(Cyclic.Group.Modulus.init)
            Self.record("Cyclic.Group.successor(of:modulus:)", expected: 0) {
                Benchmark.consume(Cyclic.Group.successor(of: index, modulus: modulus))
            }
        }

        @Test
        func `Cyclic Group predecessor of index by hand`() throws(Cyclic.Group.Modulus.Error) {
            let index: Index<Slot> = 0
            let modulus = try Index<Slot>.Count(Cardinal(UInt(5))).map(Cyclic.Group.Modulus.init)
            Self.record("Cyclic.Group.predecessor(of:modulus:)", expected: 0) {
                Benchmark.consume(Cyclic.Group.predecessor(of: index, modulus: modulus))
            }
        }

        @Test
        func `Cyclic Group advanced index by hand`() throws(Cyclic.Group.Modulus.Error) {
            let index: Index<Slot> = 2
            let offset = Index<Slot>.Offset(exactly: 7)
            let modulus = try Index<Slot>.Count(Cardinal(UInt(5))).map(Cyclic.Group.Modulus.init)
            Self.record("Cyclic.Group.advanced(_: Index::Index<Tag>, by: Index::Index<Tag>.Offset, modulus: Index::Index<Tag>.Modulus)", expected: 0) {
                Benchmark.consume(Cyclic.Group.advanced(index, by: offset, modulus: modulus))
            }
        }

        @Test
        func `Cyclic Group physical by hand`() throws(Cyclic.Group.Modulus.Error) {
            let logical: Index<Slot> = 3
            let head: Index<Slot> = 4
            let modulus = try Index<Slot>.Count(Cardinal(UInt(5))).map(Cyclic.Group.Modulus.init)
            Self.record("Cyclic.Group.physical(forLogical:head:modulus:)", expected: 0) {
                Benchmark.consume(Cyclic.Group.physical(forLogical: logical, head: head, modulus: modulus))
            }
        }
    }

    extension Allocations {
        @Test
        func `Cyclic Group Static init by hand`() {
            Self.record("Cyclic.Group.Static.init()", expected: 0) { Benchmark.consume(Five()) }
        }

        @Test
        func `Cyclic Group Static Element init by hand`() {
            let position = Ordinal(UInt(3))
            Self.record("Cyclic.Group.Static.Element.init(_:)", expected: 0) {
                do throws(Five.Element.Error) { Benchmark.consume(try Five.Element(position)) } catch { Benchmark.consume(error) }
            }
        }

        @Test
        func `Cyclic Group Static Element init unchecked by hand`() {
            let position = Ordinal(UInt(3))
            Self.record("Cyclic.Group.Static.Element.init(__unchecked:)", expected: 0) {
                Benchmark.consume(Five.Element(__unchecked: position))
            }
        }

        @Test
        func `Cyclic Group Static Element init wrapping by hand`() {
            let position = Ordinal(UInt(13))
            Self.record("Cyclic.Group.Static.Element.init(wrapping:)", expected: 0) {
                do throws(Five.Element.Error) { Benchmark.consume(try Five.Element(wrapping: position)) } catch { Benchmark.consume(error) }
            }
        }

        @Test
        func `Cyclic Group Static Element order by hand`() {
            Self.record("Cyclic.Group.Static.Element.order", expected: 0) { Benchmark.consume(Five.Element.order) }
        }

        @Test
        func `Cyclic Group Static Element zero by hand`() {
            Self.record("Cyclic.Group.Static.Element.zero", expected: 0) { Benchmark.consume(Five.Element.zero) }
        }

        @Test
        func `Cyclic Group Static Element one by hand`() {
            Self.record("Cyclic.Group.Static.Element.one", expected: 0) { Benchmark.consume(Five.Element.one) }
        }

        @Test
        func `Cyclic Group Static Element equal by hand`() {
            let lhs = Five.Element(__unchecked: Ordinal(UInt(2)))
            let rhs = Five.Element(__unchecked: Ordinal(UInt(3)))
            Self.record("Cyclic.Group.Static.Element.==(_:_:)", expected: 0) { Benchmark.consume(lhs == rhs) }
        }

        @Test
        func `Cyclic Group Static Element less by hand`() {
            let lhs = Five.Element(__unchecked: Ordinal(UInt(2)))
            let rhs = Five.Element(__unchecked: Ordinal(UInt(3)))
            Self.record("Cyclic.Group.Static.Element.<(_:_:)", expected: 0) { Benchmark.consume(lhs < rhs) }
        }

        @Test
        func `Cyclic Group Static Element less or equal by hand`() {
            let lhs = Five.Element(__unchecked: Ordinal(UInt(2)))
            let rhs = Five.Element(__unchecked: Ordinal(UInt(3)))
            Self.record("Cyclic.Group.Static.Element.<=(_:_:)", expected: 0) { Benchmark.consume(lhs <= rhs) }
        }

        @Test
        func `Cyclic Group Static Element greater by hand`() {
            let lhs = Five.Element(__unchecked: Ordinal(UInt(2)))
            let rhs = Five.Element(__unchecked: Ordinal(UInt(3)))
            Self.record("Cyclic.Group.Static.Element.>(_:_:)", expected: 0) { Benchmark.consume(lhs > rhs) }
        }

        @Test
        func `Cyclic Group Static Element greater or equal by hand`() {
            let lhs = Five.Element(__unchecked: Ordinal(UInt(2)))
            let rhs = Five.Element(__unchecked: Ordinal(UInt(3)))
            Self.record("Cyclic.Group.Static.Element.>=(_:_:)", expected: 0) { Benchmark.consume(lhs >= rhs) }
        }

        @Test
        func `Cyclic Group Static Element hash by hand`() {
            let element = Five.Element(__unchecked: Ordinal(UInt(2)))
            var hasher = Hasher()
            Self.record("Cyclic.Group.Static.Element.hash(into:)", expected: 0) {
                element.hash(into: &hasher)
                Benchmark.consume(hasher)
            }
        }

        @Test
        func `Cyclic Group Static Element description by hand`() {
            let element = Five.Element(__unchecked: Ordinal(UInt(2)))
            Self.record("Cyclic.Group.Static.Element.description", expected: 1) {
                Benchmark.consume(element.description)
            }
        }

        @Test
        func `Cyclic Group Static Element plus by hand`() {
            let lhs = Five.Element(__unchecked: Ordinal(UInt(3)))
            let rhs = Five.Element(__unchecked: Ordinal(UInt(4)))
            Self.record("Cyclic.Group.Static.Element.+(_:_:)", expected: 0) { Benchmark.consume(lhs + rhs) }
        }

        @Test
        func `Cyclic Group Static Element minus by hand`() {
            let lhs = Five.Element(__unchecked: Ordinal(UInt(1)))
            let rhs = Five.Element(__unchecked: Ordinal(UInt(3)))
            Self.record("Cyclic.Group.Static.Element.-(_:_:)", expected: 0) { Benchmark.consume(lhs - rhs) }
        }

        @Test
        func `Cyclic Group Static Element plus assign by hand`() {
            var lhs = Five.Element(__unchecked: Ordinal(UInt(3)))
            let rhs = Five.Element(__unchecked: Ordinal(UInt(4)))
            Self.record("Cyclic.Group.Static.Element.+=(_:_:)", expected: 0) {
                lhs += rhs
                Benchmark.consume(lhs)
            }
        }

        @Test
        func `Cyclic Group Static Element minus assign by hand`() {
            var lhs = Five.Element(__unchecked: Ordinal(UInt(1)))
            let rhs = Five.Element(__unchecked: Ordinal(UInt(3)))
            Self.record("Cyclic.Group.Static.Element.-=(_:_:)", expected: 0) {
                lhs -= rhs
                Benchmark.consume(lhs)
            }
        }

        @Test
        func `Cyclic Group Static Element inverse by hand`() {
            let element = Five.Element(__unchecked: Ordinal(UInt(2)))
            Self.record("Cyclic.Group.Static.Element.inverse", expected: 0) { Benchmark.consume(element.inverse) }
        }
    }

    extension Allocations {
        @Test
        func `Cyclic Group Static count by hand`() {
            Self.record("Cyclic.Group.Static.count", expected: 0) { Benchmark.consume(Five.count) }
        }

        @Test
        func `Cyclic Group Static underestimatedCount by hand`() {
            let group = Five()
            Self.record("Cyclic.Group.Static.underestimatedCount", expected: 0) {
                Benchmark.consume(group.underestimatedCount)
            }
        }

        @Test
        func `Cyclic Group Static makeIterator by hand`() {
            let group = Five()
            Self.record("Cyclic.Group.Static.makeIterator()", expected: 0) {
                let iterator: Five.Iterator = group.makeIterator()
                Benchmark.consume(iterator)
            }
        }

        @Test
        func `Cyclic Group Static iterableMakeIterator by hand`() {
            let group = Five()
            Self.record("Cyclic.Group.Static.iterableMakeIterator()", expected: 0) {
                let iterator = group.iterableMakeIterator()
                _ = consume iterator
            }
        }

        @Test
        func `Cyclic Group Static Iterator next by hand`() {
            var iterator: Five.Iterator = Five().makeIterator()
            Self.record("Cyclic.Group.Static.Iterator.next()", expected: 0) { Benchmark.consume(iterator.next()) }
        }
    }

    extension Allocations {
        private typealias Slotted = Tagged<Slot, Five.Element>

        @Test
        func `Tagged init from Static Element by hand`() {
            let element = Five.Element(__unchecked: Ordinal(UInt(2)))
            Self.record("Tagged.init(_: Cyclic::Cyclic.Group.Static<N>.Element)", expected: 0) {
                Benchmark.consume(Slotted(element))
            }
        }

        @Test
        func `Tagged init from Ordinal by hand`() {
            let position = Ordinal(UInt(2))
            Self.record("Tagged.init(_: Ordinal::Ordinal)", expected: 0) {
                do throws(Five.Element.Error) { Benchmark.consume(try Slotted(position)) } catch { Benchmark.consume(error) }
            }
        }

        @Test
        func `Tagged init wrapping by hand`() {
            let position = Ordinal(UInt(12))
            Self.record("Tagged.init(wrapping:)", expected: 0) { do throws(Five.Element.Error) { Benchmark.consume(try Slotted(wrapping: position)) } catch { Benchmark.consume(error) } }
        }

        @Test
        func `Tagged plus by hand`() {
            let lhs = Slotted(Five.Element(__unchecked: Ordinal(UInt(3))))
            let rhs = Slotted(Five.Element(__unchecked: Ordinal(UInt(4))))
            Self.record("Tagged.+(_:_:)", expected: 0) { Benchmark.consume(lhs + rhs) }
        }

        @Test
        func `Tagged minus by hand`() {
            let lhs = Slotted(Five.Element(__unchecked: Ordinal(UInt(1))))
            let rhs = Slotted(Five.Element(__unchecked: Ordinal(UInt(3))))
            Self.record("Tagged.-(_:_:)", expected: 0) { Benchmark.consume(lhs - rhs) }
        }

        @Test
        func `Tagged plus assign by hand`() {
            var lhs = Slotted(Five.Element(__unchecked: Ordinal(UInt(3))))
            let rhs = Slotted(Five.Element(__unchecked: Ordinal(UInt(4))))
            Self.record("Tagged.+=(_:_:)", expected: 0) {
                lhs += rhs
                Benchmark.consume(lhs)
            }
        }

        @Test
        func `Tagged minus assign by hand`() {
            var lhs = Slotted(Five.Element(__unchecked: Ordinal(UInt(1))))
            let rhs = Slotted(Five.Element(__unchecked: Ordinal(UInt(3))))
            Self.record("Tagged.-=(_:_:)", expected: 0) {
                lhs -= rhs
                Benchmark.consume(lhs)
            }
        }

        @Test
        func `Tagged inverse by hand`() {
            let element = Slotted(Five.Element(__unchecked: Ordinal(UInt(2))))
            Self.record("Tagged.inverse()", expected: 0) { Benchmark.consume(element.inverse()) }
        }
    }
#endif
