# cyclic

Use this package when positions wrap around: ring-buffer heads and tails, rotations, any arithmetic in the integers modulo n.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/cyclic", branch: "main")`
- `.product(name: "Cyclic", package: "cyclic")`
- `.product(name: "Cyclic Test Support", package: "cyclic")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Cyclic` (library)
- `Cyclic Test Support` (library)

## Traits

- `Index`
- `Tagged`
- `Iterator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Cyclic

- `Cyclic` (enum)
- `Cyclic.Group` (enum)
- `Cyclic.Group.Element` (struct)
- `Cyclic.Group.Modulus` (struct)
- `Cyclic.Group.Modulus.Error` (enum)
- `Cyclic.Group.Static` (struct)
- `Cyclic.Group.Static.Element` (struct)
- `Cyclic.Group.Static.Element.Error` (enum)
- `Cyclic.Group.Static.IterableIterator` (typealias)
- `Cyclic.Group.Static.Iterator` (struct)
- `Tagged.Cyclic` (typealias)
- `Tagged.Modulus` (typealias)
