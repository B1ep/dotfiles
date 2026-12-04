import QtQuick

Rectangle {
    id: root
    width: 1920; height: 1080
    color: "#000000"

    readonly property real u: height / 1080   // scales everything with the screen
    readonly property string mono: "JetBrains Mono"
    property int session: sessionModel.lastIndex >= 0 ? sessionModel.lastIndex : 0
    property string sessionName: ""
    property string status: "[ AUTHENTICATION REQUIRED ]"

    function login() { status = "[ VERIFYING ]"; sddm.login(user.text, password.text, session) }

    Connections {
        target: sddm
        function onLoginFailed() {
            root.status = "⚠ ACCESS DENIED"
            password.text = ""
            password.forceActiveFocus()
        }
    }

    // Looks up the name of the selected session
    Repeater {
        model: sessionModel
        Item {
            readonly property bool current: index === root.session
            onCurrentChanged: if (current) root.sessionName = model.name
            Component.onCompleted: if (current) root.sessionName = model.name
        }
    }

    Image {
        anchors.fill: parent
        source: config.background
        fillMode: Image.PreserveAspectCrop
    }

    component Label: Text {
        color: "#c8c8c8"
        font.family: root.mono
        font.pixelSize: 15 * root.u
    }

    component Action: Label {
        signal clicked()
        color: area.containsMouse ? "#ffffff" : "#808080"
        MouseArea { id: area; anchors.fill: parent; anchors.margins: -8; hoverEnabled: true; onClicked: parent.clicked() }
    }

    Column {
        anchors { horizontalCenter: parent.horizontalCenter; top: parent.top; topMargin: 80 * root.u }
        spacing: 8 * root.u
        Label { anchors.horizontalCenter: parent.horizontalCenter; text: "▂▃▄▅ VOID SYSTEM ▅▄▃▂"; color: "#ffffff"; font.pixelSize: 30 * root.u; font.bold: true }
        Label { anchors.horizontalCenter: parent.horizontalCenter; text: "[SECURITY PROTOCOL ACTIVE]" }
    }

    // Everything here sits inside the circle
    Column {
        anchors.centerIn: parent
        spacing: 14 * root.u

        Label {
            id: clock
            anchors.horizontalCenter: parent.horizontalCenter
            color: "#ffffff"; font.pixelSize: 68 * root.u; font.bold: true
            function tick() { text = Qt.formatTime(new Date(), "HH:mm") }
            Component.onCompleted: tick()
            Timer { interval: 1000; running: true; repeat: true; onTriggered: clock.tick() }
        }
        Row {
            anchors.horizontalCenter: parent.horizontalCenter
            Label { text: ">> OPERATOR: " }
            TextInput {
                id: user
                text: userModel.lastUser
                color: "#ffffff"; font.family: root.mono; font.pixelSize: 15 * root.u
                width: Math.max(contentWidth + 4, 60 * root.u)
                KeyNavigation.tab: password
                onAccepted: password.forceActiveFocus()
            }
        }
        Rectangle {
            anchors.horizontalCenter: parent.horizontalCenter
            width: 300 * root.u; height: 44 * root.u; radius: 5 * root.u
            color: "#141414"; border { color: password.activeFocus ? "#c8c8c8" : "#606060"; width: 2 }
            TextInput {
                id: password
                anchors { fill: parent; margins: 10 * root.u }
                verticalAlignment: TextInput.AlignVCenter; horizontalAlignment: TextInput.AlignHCenter
                echoMode: TextInput.Password; clip: true
                color: "#ffffff"; font.family: root.mono; font.pixelSize: 16 * root.u
                KeyNavigation.tab: user
                onAccepted: root.login()
            }
            Label { anchors.centerIn: parent; text: "▸ ENTER PASSKEY..."; color: "#808080"; visible: password.text === "" }
        }
        Label { anchors.horizontalCenter: parent.horizontalCenter; text: root.status; font.pixelSize: 13 * root.u }
        Label { anchors.horizontalCenter: parent.horizontalCenter; text: "CAPS LOCK ON"; opacity: keyboard.capsLock ? 1 : 0; font.pixelSize: 12 * root.u }
    }

    Action {
        anchors { left: parent.left; bottom: parent.bottom; margins: 40 * root.u }
        text: "SESSION: " + root.sessionName.toUpperCase()
        onClicked: root.session = (root.session + 1) % sessionModel.rowCount()
    }
    Row {
        anchors { right: parent.right; bottom: parent.bottom; margins: 40 * root.u }
        spacing: 30 * root.u
        Action { text: "SUSPEND"; onClicked: sddm.suspend() }
        Action { text: "REBOOT"; onClicked: sddm.reboot() }
        Action { text: "SHUT DOWN"; onClicked: sddm.powerOff() }
    }

    Component.onCompleted: user.text === "" ? user.forceActiveFocus() : password.forceActiveFocus()
}
