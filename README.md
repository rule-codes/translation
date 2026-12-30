# translation

Use this package when you need the operation "move by this offset" as a value that can be composed, inverted and applied, rather than the offset itself.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/translation", branch: "main")`
- `.product(name: "Translation", package: "translation")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Translation` (library)

## Traits

- `Affine`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Translation

- `Translation` (struct)
