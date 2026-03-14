//
// This file is part of Sugar Dark, a theme for the Simple Display Desktop Manager.
//

import QtQuick 2.11
import QtQuick.Layouts 1.11
import QtQuick.Controls 2.4
import QtGraphicalEffects 1.11
import "Components"

Pane {
    id: root

    height: config.ScreenHeight || Screen.height
    width: config.ScreenWidth || Screen.width

    LayoutMirroring.enabled: config.ForceRightToLeft == "true" ? true : Qt.application.layoutDirection === Qt.RightToLeft
    LayoutMirroring.childrenInherit: true

    padding: config.ScreenPadding
    palette.button: "transparent"
    palette.highlight: config.AccentColor
    palette.text: config.MainColor
    palette.buttonText: config.MainColor
    palette.window: "#444"

    font.family: config.Font
    font.pointSize: config.FontSize !== "" ? config.FontSize : parseInt(height / 80)
    focus: true

    Item {
        id: sizeHelper
        anchors.fill: parent

        Image {
            id: backgroundImage
            anchors.fill: parent
            source: config.background || config.Background
            fillMode: config.ScaleImageCropped == "true" ? Image.PreserveAspectCrop : Image.PreserveAspectFit
            asynchronous: true
            cache: true
            clip: true
            mipmap: true
        }

        Rectangle {
            anchors.fill: parent
            color: "#000000"
            opacity: 0.30
        }

        Rectangle {
            id: loginCard

            width: Math.min(parent.width * 0.31, 460)
            height: Math.min(parent.height * 0.72, 620)

            anchors.left: parent.left
            anchors.leftMargin: Math.max(64, parent.width * 0.07)
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: -18

            radius: 20
            color: "#000000"
            opacity: 0.65

            border.width: 1
            border.color: "#14ffffff"

            z: 1
        }

        LoginForm {
            id: form

            anchors.fill: loginCard
            anchors.leftMargin: 22
            anchors.rightMargin: 22
            anchors.topMargin: 18
            anchors.bottomMargin: 18

            z: 2
            virtualKeyboardActive: virtualKeyboard.state == "visible" ? true : false
        }

        Button {
            id: vkb
            visible: virtualKeyboard.status == Loader.Ready && config.ForceHideVirtualKeyboardButton == "false"
            onClicked: virtualKeyboard.switchState()

            anchors.top: loginCard.bottom
            anchors.topMargin: 14
            anchors.horizontalCenter: loginCard.horizontalCenter

            z: 2

            contentItem: Text {
                text: config.TranslateVirtualKeyboardButton || "Virtual Keyboard"
                color: parent.visualFocus ? palette.highlight : palette.text
                font.family: root.font.family
                font.pointSize: root.font.pointSize * 0.8
                horizontalAlignment: Text.AlignHCenter
            }

            background: Rectangle {
                color: "transparent"
            }
        }

        Loader {
            id: virtualKeyboard
            source: "Components/VirtualKeyboard.qml"
            state: "hidden"
            property bool keyboardActive: item ? item.active : false
            onKeyboardActiveChanged: keyboardActive ? state = "visible" : state = "hidden"
            width: parent.width
            z: 3

            function switchState() {
                state = state == "hidden" ? "visible" : "hidden"
            }

            states: [
                State {
                    name: "visible"
                    PropertyChanges {
                        target: form
                        systemButtonVisibility: false
                        clockVisibility: false
                    }
                    PropertyChanges {
                        target: virtualKeyboard
                        y: root.height - virtualKeyboard.height
                        opacity: 1
                    }
                },
                State {
                    name: "hidden"
                    PropertyChanges {
                        target: virtualKeyboard
                        y: root.height - root.height / 4
                        opacity: 0
                    }
                }
            ]

            transitions: [
                Transition {
                    from: "hidden"
                    to: "visible"
                    SequentialAnimation {
                        ScriptAction {
                            script: {
                                virtualKeyboard.item.activated = true;
                                Qt.inputMethod.show();
                            }
                        }
                        ParallelAnimation {
                            NumberAnimation {
                                target: virtualKeyboard
                                property: "y"
                                duration: 100
                                easing.type: Easing.OutQuad
                            }
                            OpacityAnimator {
                                target: virtualKeyboard
                                duration: 100
                                easing.type: Easing.OutQuad
                            }
                        }
                    }
                },
                Transition {
                    from: "visible"
                    to: "hidden"
                    SequentialAnimation {
                        ParallelAnimation {
                            NumberAnimation {
                                target: virtualKeyboard
                                property: "y"
                                duration: 100
                                easing.type: Easing.InQuad
                            }
                            OpacityAnimator {
                                target: virtualKeyboard
                                duration: 100
                                easing.type: Easing.InQuad
                            }
                        }
                        ScriptAction {
                            script: {
                                Qt.inputMethod.hide();
                            }
                        }
                    }
                }
            ]
        }

        MouseArea {
            anchors.fill: parent
            onClicked: root.forceActiveFocus()
        }
    }
}
