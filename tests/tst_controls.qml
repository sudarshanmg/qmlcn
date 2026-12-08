import QtQuick
import QtTest
import "ui"

// Regression tests for layout bugs that once shipped. Run with:
//   tests/run.sh     (installs the components into tests/ui, then qmltestrunner)
Item {
    width: 400; height: 400

    Button { id: narrow; width: 60; text: "A label far too long for sixty pixels" }
    Button { id: big; text: "Big"; font.pixelSize: 40 }
    Toggle { id: toggle; width: 60; text: "Another very long label" }
    Button { id: highlighted; highlighted: true }
    Button { id: flatButton; flat: true }
    Button { id: destructiveHighlighted; variant: Button.Destructive; highlighted: true }
    Select { id: select; width: 80; model: ["An option label that cannot fit"] }

    // The text item IconLabel draws, found by its `truncated` property.
    function label(item) {
        for (const c of item.children)
            if (c.truncated !== undefined) return c
        return null
    }

    TestCase {
        name: "Controls"
        when: windowShown

        function test_long_label_elides_inside_padding() {
            for (const b of [narrow, toggle]) {
                const t = label(b.contentItem)
                verify(t, "IconLabel has a text item")
                verify(t.truncated, `${b.text} is elided`)
                verify(b.contentItem.x >= b.leftPadding, "content starts at the left padding")
                verify(b.contentItem.x + b.contentItem.width <= b.width - b.rightPadding + 0.5,
                       "content ends at the right padding")
            }
        }

        function test_select_label_elides() {
            verify(select.contentItem.truncated)
        }

        function test_large_text_grows_the_button() {
            verify(big.height >= big.contentItem.implicitHeight + big.topPadding + big.bottomPadding,
                   `height ${big.height} fits 40px text`)
            compare(narrow.height, Theme.controlHeight, "normal text keeps the density height")
        }

        function test_flat_and_highlighted_map_to_variants() {
            compare(highlighted._variant, Button.Primary)
            compare(flatButton._variant, Button.Ghost)
            compare(destructiveHighlighted._variant, Button.Destructive, "an explicit variant wins")
        }
    }
}
