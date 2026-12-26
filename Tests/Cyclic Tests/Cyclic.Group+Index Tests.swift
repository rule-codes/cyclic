#if Index
    import Difference
    import Cardinal
    import Cyclic
    import Index
    import Ordinal
    import Tagged
    import Testing

    private enum Slot {}

    private func index(_ rawValue: UInt) -> Index<Slot> {
        Index<Slot>(Ordinal(rawValue))
    }

    private func modulus(
        _ rawValue: UInt
    ) throws(Cyclic.Group.Modulus.Error) -> Index<Slot>.Modulus {
        try Index<Slot>.Count(Cardinal(rawValue)).map(Cyclic.Group.Modulus.init)
    }

    private func offset(_ rawValue: Int) -> Index<Slot>.Offset {
        Index<Slot>.Offset(exactly: rawValue)
    }

    enum `Cyclic.Group+Index Tests` {}

    extension `Cyclic.Group+Index Tests` {
        @Suite
        struct `Index Tests` {
            @Suite struct `Edge Case` {}
        }
    }

    extension `Cyclic.Group+Index Tests`.`Index Tests` {
        @Suite struct `Valid modular operations` {}

        @Suite struct `Ring buffer integration` {}
    }

    extension `Cyclic.Group+Index Tests`.`Index Tests`.`Valid modular operations` {

        @Test
        func `successor without wrap`() throws(Cyclic.Group.Modulus.Error) {
            let next = try Cyclic.Group.successor(of: index(2), modulus: modulus(5))
            #expect(next.underlying == Ordinal(3))
        }

        @Test
        func `predecessor without wrap`() throws(Cyclic.Group.Modulus.Error) {
            let previous = try Cyclic.Group.predecessor(of: index(3), modulus: modulus(5))
            #expect(previous.underlying == Ordinal(2))
        }

        @Test
        func `positive and negative typed offsets advance`() throws(Cyclic.Group.Modulus.Error) {
            let forward = try Cyclic.Group.advanced(
                index(2),
                by: offset(3),
                modulus: modulus(10)
            )
            let backward = try Cyclic.Group.advanced(
                index(5),
                by: offset(-2),
                modulus: modulus(10)
            )

            #expect(forward.underlying == Ordinal(5))
            #expect(backward.underlying == Ordinal(3))
        }

        @Test
        func `logical index maps to physical index`() throws(Cyclic.Group.Modulus.Error) {
            let physical = try Cyclic.Group.physical(
                forLogical: index(3),
                head: index(2),
                modulus: modulus(10)
            )

            #expect(physical.underlying == Ordinal(5))
        }
    }

    extension `Cyclic.Group+Index Tests`.`Index Tests`.`Edge Case` {

        @Test
        func `successor and predecessor wrap`() throws(Cyclic.Group.Modulus.Error) {
            let next = try Cyclic.Group.successor(of: index(4), modulus: modulus(5))
            let previous = try Cyclic.Group.predecessor(of: index(0), modulus: modulus(5))

            #expect(next.underlying == Ordinal(0))
            #expect(previous.underlying == Ordinal(4))
        }

        @Test
        func `typed offsets wrap in both directions`() throws(Cyclic.Group.Modulus.Error) {
            let forward = try Cyclic.Group.advanced(
                index(3),
                by: offset(4),
                modulus: modulus(5)
            )
            let backward = try Cyclic.Group.advanced(
                index(1),
                by: offset(-3),
                modulus: modulus(5)
            )

            #expect(forward.underlying == Ordinal(2))
            #expect(backward.underlying == Ordinal(3))
        }
    }

    extension `Cyclic.Group+Index Tests`.`Index Tests`.`Ring buffer integration` {

        @Test
        func `ring buffer simulation remains in its typed domain`() throws(Cyclic.Group.Modulus.Error) {
            let capacity = try modulus(4)
            var head = index(0)
            var tail = index(0)

            tail = Cyclic.Group.successor(of: tail, modulus: capacity)
            tail = Cyclic.Group.successor(of: tail, modulus: capacity)
            tail = Cyclic.Group.successor(of: tail, modulus: capacity)
            head = Cyclic.Group.successor(of: head, modulus: capacity)
            tail = Cyclic.Group.successor(of: tail, modulus: capacity)
            tail = Cyclic.Group.successor(of: tail, modulus: capacity)

            #expect(head.underlying == Ordinal(1))
            #expect(tail.underlying == Ordinal(1))
        }
    }
#endif
