import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

// Ctrl+G: a line number, Enter, there. Vim's : asks for a command the same way.
Popup {
    id: popup

    signal accepted(int line)

    property bool commanding: false
    // What was asked for, once this has closed.
    property string command: ""
    property string problem: ""

    function ask(commanding) {
        popup.commanding = commanding
        open()
    }

    modal: true
    focus: true
    padding: 16
    Overlay.modal: Rectangle { color: Qt.rgba(0, 0, 0, 0.55) }
    // There and gone at once: Plain animates nothing.
    enter: Transition {}
    exit: Transition {}
    // Focused as it starts to show, so a quick Ctrl+G 1 2 Enter lands every
    // key in the field.
    onAboutToShow: {
        field.text = ""
        command = ""
        problem = ""
        field.placeholder = commanding ? "w  q  wq  42" : qsTr("1 to %1").arg(editing.lineCount())
        field.forceActiveFocus()
    }

    background: DialogBackground {}

    contentItem: ColumnLayout {
        spacing: 8
        Label { text: popup.commanding ? qsTr("Command") : qsTr("Go to line"); color: theme.brightForeground }
        FindField {
            id: field
            Layout.preferredWidth: 220
            inputMethodHints: popup.commanding ? Qt.ImhNoPredictiveText : Qt.ImhDigitsOnly
            validator: popup.commanding ? null : lineNumber
            onTextEdited: popup.problem = ""
            Keys.onReturnPressed: popup.go()
            Keys.onEnterPressed: popup.go()
            IntValidator { id: lineNumber; bottom: 1 }
        }
        Label {
            visible: text.length > 0
            Layout.maximumWidth: field.Layout.preferredWidth
            text: popup.problem
            textFormat: Text.PlainText
            color: theme.red
            wrapMode: Text.Wrap
        }
    }

    // Read as the validator reads it: in the language's own digits and
    // grouping, so 1,000 is line 1000, not 1.
    function go() {
        if (commanding) {
            problem = vim.problemWith(field.text)
            if (problem.length === 0) {
                command = field.text
                close()
            }
            return
        }
        let line = NaN
        try {
            line = Number.fromLocaleString(Qt.locale(), field.text)
        } catch (error) {
            return
        }
        if (Number.isInteger(line) && line > 0) {
            close()
            accepted(line)
        }
    }
}
