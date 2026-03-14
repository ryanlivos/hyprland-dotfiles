//
// This file is part of Sugar Dark, a theme for the Simple Display Desktop Manager.
//

import QtQuick 2.11
import QtQuick.Layouts 1.11
import SddmComponents 2.0 as SDDM

ColumnLayout {
    id: formContainer
    anchors.fill: parent
    spacing: 12

    SDDM.TextConstants { id: textConstants }

    property int p: config.ScreenPadding
    property string a: config.FormPosition
    property alias systemButtonVisibility: systemButtons.visible
    property alias clockVisibility: clock.visible
    property bool virtualKeyboardActive

    Item {
        Layout.fillWidth: true
        Layout.preferredHeight: 8
    }

    Clock {
        id: clock
        Layout.alignment: Qt.AlignHCenter
        Layout.fillWidth: true
        Layout.preferredHeight: formContainer.height * 0.22
        Layout.maximumHeight: formContainer.height * 0.22
        Layout.leftMargin: p != "0" ? a == "left" ? -p : a == "right" ? p : 0 : 0
    }

    Input {
        id: input
        Layout.alignment: Qt.AlignHCenter
        Layout.fillWidth: true
        Layout.preferredHeight: formContainer.height * 0.30
        Layout.maximumHeight: formContainer.height * 0.30
        Layout.leftMargin: p != "0" ? a == "left" ? -p : a == "right" ? p : 0 : 0
        Layout.topMargin: virtualKeyboardActive ? -height * 0.8 : 0
    }

    Item {
        Layout.fillWidth: true
        Layout.fillHeight: true
        Layout.minimumHeight: 12
    }

    SystemButtons {
        id: systemButtons
        Layout.alignment: Qt.AlignHCenter
        Layout.fillWidth: true
        Layout.preferredHeight: formContainer.height * 0.18
        Layout.maximumHeight: formContainer.height * 0.18
        Layout.leftMargin: p != "0" ? a == "left" ? -p : a == "right" ? p : 0 : 0
        exposedLogin: input.exposeLogin
    }
}
