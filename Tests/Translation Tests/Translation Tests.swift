import Displacement
import Standard_Library_Extensions_Test_Support
import Testing
import Translation
import Vector

enum `Translation Tests` {}

extension `Translation Tests` {
    @Suite struct `Translations preserve composition and inversion` {
        @Test func `Translation composition and inversion are independent of dimension`() {
            let first = Translation(offset: Displacement(components: Vector<3, Int>([1, 2, 3])))
            let second = Translation(offset: Displacement(components: Vector<3, Int>([4, 5, 6])))
            #expect(first.composed(with: second).offset.components == Vector([5, 7, 9]))
            #expect(first.composed(with: first.inverted()) == .identity)
            #expect(first.composed(with: .identity) == first)
        }
        @Test func `Translations reuse native durations`() {
            let operation = Translation(offset: Swift::Duration.seconds(3))
            #expect(operation.inverted().offset == .seconds(-3))
        }

        #if os(macOS) || os(Linux) || os(Windows)
            @Test(.hang)
            func `Composition reaches the largest offset and stops the program past it`() async {
                #expect(Translation(offset: Int.max - 1).composed(with: Translation(offset: 1)).offset == .max)
                await #expect(processExitsWith: .failure) {
                    print(Translation(offset: Int.max).composed(with: Translation(offset: 1)))
                }
            }

            @Test(.hang)
            func `The smallest offset has no inverse and stops the program`() async {
                #expect(Translation(offset: Int.min + 1).inverted().offset == .max)
                await #expect(processExitsWith: .failure) {
                    print(Translation(offset: Int.min).inverted())
                }
            }
        #endif
    }
}
