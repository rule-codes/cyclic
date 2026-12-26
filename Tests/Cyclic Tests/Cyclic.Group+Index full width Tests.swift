#if Index
    import Cardinal
    import Cyclic
    import Difference
    import Index
    import Ordinal
    import Tagged
    import Testing

    private struct Domain: ~Copyable, ~Escapable {}

    enum `Cyclic.Group+Index full width Tests` {}

    extension `Cyclic.Group+Index full width Tests` {
        @Suite struct `Modular indices preserve full width offsets` {
            @Test(arguments: [UInt(1), 2, 3, 5, 97, UInt(Int.max) + 1, UInt.max])
            func `signed offsets agree with an exact integer oracle`(capacity: UInt) throws(Cyclic.Group.Modulus.Error) {
                let modulus = try modulus(capacity)
                let magnitudes: [UInt] = [
                    0, 1, 2, UInt(Int.max), UInt(Int.max) + 1, UInt.max - 1, UInt.max,
                ]
                for position in [0, 1, 2, capacity - 1, UInt.max] {
                    let index = Index<Domain>(Ordinal(position))
                    for magnitude in magnitudes {
                        for negative in [false, true] {
                            let difference = Difference(
                                polarity: negative ? .negative : .positive,
                                magnitude: .init(Cardinal(magnitude))
                            )
                            let offset = Index<Domain>.Offset(difference)
                            let result = Cyclic.Group.advanced(
                                index,
                                by: offset,
                                modulus: modulus
                            )
                            let signed = negative ? -Int128(magnitude) : Int128(magnitude)

                            #expect(
                                result.underlying.rawValue
                                    == reduced(Int128(position) + signed, capacity)
                            )
                            #expect(result.underlying.rawValue < capacity)
                        }
                    }
                }
            }

            @Test
            func `count conversion cannot reverse a positive offset`() throws(Cyclic.Group.Modulus.Error) {
                let count = Index<Domain>.Count(Cardinal(UInt.max))
                let result = try Cyclic.Group.advanced(
                    Index<Domain>(Ordinal(2)),
                    by: Index<Domain>.Offset(count),
                    modulus: modulus(5)
                )
                #expect(result.underlying == Ordinal(2))
            }

            @Test
            func `minimum signed offset retains its magnitude`() throws(Cyclic.Group.Modulus.Error) {
                let result = try Cyclic.Group.advanced(
                    Index<Domain>(Ordinal(UInt.max)),
                    by: Index<Domain>.Offset(exactly: Int.min),
                    modulus: modulus(UInt.max)
                )
                #expect(
                    result.underlying.rawValue == reduced(Int128(UInt.max) + Int128(Int.min), UInt.max)
                )
            }

            @Test
            func `physical indexing avoids overflow before reduction`() throws(Cyclic.Group.Modulus.Error) {
                let result = try Cyclic.Group.physical(
                    forLogical: Index<Domain>(Ordinal(UInt.max - 1)),
                    head: Index<Domain>(Ordinal(UInt.max - 1)),
                    modulus: modulus(UInt.max)
                )
                #expect(result.underlying.rawValue == UInt.max - 2)
            }

            @Test
            func `checked typed modulus rejects zero`() {
                #expect(throws: Cyclic.Group.Modulus.Error.zeroModulus) {
                    try modulus(0)
                }
            }
        }
    }

    private func modulus(
        _ value: UInt
    ) throws(Cyclic.Group.Modulus.Error) -> Index<Domain>.Modulus {
        try Index<Domain>.Count(Cardinal(value)).map(Cyclic.Group.Modulus.init)
    }

    private func reduced(_ value: Int128, _ capacity: UInt) -> UInt {
        let modulus = Int128(capacity)
        let remainder = value % modulus
        return UInt(remainder < 0 ? remainder + modulus : remainder)
    }
#endif
