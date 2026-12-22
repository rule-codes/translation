#if Affine
    import Affine
    import Displacement
    import Testing
    import Translation

    enum `Translation+Affine Tests` {}

    extension `Translation+Affine Tests` {
        @Suite struct `A translation moves points through an affine space` {

            @Test func `applying a translation hands its offset to the space`() {
                let line = Affine<Int, Int, Never>(translating: { $0 + $1 }, displacement: { $1 - $0 })
                #expect(Translation(by: 2).applying(to: 40, using: line) == 42)
            }

            @Test func `the labelled initialisers build the displacement of their dimension`() {
                #expect(Translation(dx: 3).offset == Displacement(dx: 3))
                #expect(Translation(dx: 3, dy: -2).offset == Displacement(dx: 3, dy: -2))
                #expect(Translation(dx: 3, dy: -2, dz: 1).offset == Displacement(dx: 3, dy: -2, dz: 1))
            }
        }
    }
#endif
