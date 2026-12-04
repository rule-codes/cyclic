public import Cyclic

extension Cyclic::Cyclic.Static.Element: ExpressibleByIntegerLiteral {

    public init(integerLiteral value: Int) {
        do throws(Self.Error) {
            self = try Self(Ordinal::Ordinal(UInt(value)))
        } catch {
            preconditionFailure(
                "Literal \(value) invalid for Cyclic.Static<\(modulus)>.Element"
            )
        }
    }
}
