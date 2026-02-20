import Testing
import SwiftUI
@testable import DropZoneModifier

@Suite struct DropZoneModifierTests {
    @Test func modifierCanBeApplied() {
        let view = Text("Drop here")
            .frame(width: 200, height: 200)
            .dropzone()
        #expect(view != nil)
    }

    @Test func modifierStructCanBeCreated() {
        let modifier = DropzoneViewModifier()
        #expect(modifier != nil)
    }
}
