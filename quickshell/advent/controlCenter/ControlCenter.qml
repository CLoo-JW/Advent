// Date edited: 03/09/2026
// Advent Control Center shell.


import QtQuick
import QtQuick.Layouts
import QtQuick.Shapes

import Quickshell
import Quickshell.Widgets
import Quickshell.Hyprland

import qs.theme
import qs.controlCenter.tabs


Scope {
    id: root


    // =========================================================
    // PUBLIC STATE
    // =========================================================

    property var anchorItem:
        null


    property string currentPage:
        "volume"


    // This controls the VISUAL open/close state.
    //
    // true:
    //      popup is opening/open
    //
    // false:
    //      popup is closing/closed
    property bool contentShown:
        false


    // IMPORTANT:
    //
    // We use contentShown instead of popup.visible.
    //
    // popup.visible remains true while the closing animation
    // is running.
    //
    // This means Control.qml also starts its reverse animation
    // immediately when close() is called.
    readonly property bool opened:
        contentShown


    // =========================================================
    // GEOMETRY
    // =========================================================

    readonly property int bodyWidth:
        650


    readonly property int bodyHeight:
        520


    // =========================================================
    // CONNECTOR
    // =========================================================

    readonly property int connectorHeight:
        4


    readonly property real connectorWidth:
        anchorItem
        ? anchorItem.width
        : 220


    readonly property real connectorLeft:
        bodyWidth
        - connectorWidth


    // =========================================================
    // POPUP BODY
    // =========================================================

    readonly property int outerRadius:
        24


    readonly property int innerMargin:
        6


    // =========================================================
    // ANCHOR POSITION
    // =========================================================

    readonly property real anchorBottomFromBarTop:
        (
            Theme.barHeight
            + (
                anchorItem
                ? anchorItem.height
                : Theme.innerHeight
            )
        ) / 2


    // =========================================================
    // COLOURS
    // =========================================================

    readonly property color outerColour:
        Qt.rgba(
            Colours.background.r,
            Colours.background.g,
            Colours.background.b,
            Theme.outerContainerOpacity
        )


    readonly property color innerColour:
        Qt.rgba(
            Colours.surface.r,
            Colours.surface.g,
            Colours.surface.b,
            0.90
        )


    // =========================================================
    // TABS
    // =========================================================

    readonly property var pages: [
        {
            key:
                "notifications",

            icon:
                "preferences-system-notifications-symbolic"
        },

        {
            key:
                "wifi",

            icon:
                "network-wireless-signal-excellent-symbolic"
        },

        {
            key:
                "microphone",

            icon:
                "microphone-sensitivity-high-symbolic"
        },

        {
            key:
                "volume",

            icon:
                "audio-volume-high-symbolic"
        }
    ]


    function pageIndex(page) {
        for (
            let i = 0;
            i < pages.length;
            i++
        ) {
            if (
                pages[i].key
                === page
            ) {
                return i;
            }
        }


        return 3;
    }


    // =========================================================
    // OPEN
    // =========================================================

    function openPage(
        page,
        item
    ) {
        if (!item)
            return;


        // Stop a previous closing timer if the user
        // reopens the popup before it finishes closing.
        closeTimer.stop();


        currentPage =
            page;


        anchorItem =
            item;


        // Reset the animation state before showing.
        contentShown =
            false;


        // The native PopupWindow needs to exist before
        // HyprlandFocusGrab can grab it.
        popup.visible =
            true;


        // Recalculate position using the current
        // Control {} widget.
        popup.anchor.updateAnchor();


        // Wait until the PopupWindow has actually been
        // created and made visible.
        Qt.callLater(() => {

            // Start opening animation.
            contentShown =
                true;


            // Grab focus AFTER the popup exists.
            //
            // Clicking outside will now trigger
            // focusGrab.onCleared instead of immediately
            // destroying the PopupWindow.
            focusGrab.active =
                true;
        });
    }


    // =========================================================
    // TOGGLE
    // =========================================================

    function togglePage(
        page,
        item
    ) {
        // Same page clicked while open:
        //
        // close it.
        if (
            popup.visible
            && contentShown
            && currentPage === page
            && anchorItem === item
        ) {
            close();

            return;
        }


        // Popup already open but another tab was requested.
        //
        // Just switch pages instead of reopening the window.
        if (
            popup.visible
            && contentShown
            && anchorItem === item
        ) {
            currentPage =
                page;

            return;
        }


        openPage(
            page,
            item
        );
    }


    // =========================================================
    // CLOSE
    // =========================================================

    function close() {
        if (
            !popup.visible
            || !contentShown
        ) {
            return;
        }


        // -----------------------------------------------------
        // START REVERSE ANIMATION
        // -----------------------------------------------------
        //
        // scale:
        //
        //      1.0
        //       ↓
        //      0.10
        //
        // opacity:
        //
        //      1.0
        //       ↓
        //      0.0
        //
        // Control.qml:
        //
        //      controlCenter.opened
        //              ↓
        //            false
        //
        // so its right→left opening animation also
        // reverses immediately.

        contentShown =
            false;


        // If close() came from clicking the Control widget
        // itself rather than an outside click, the focus grab
        // may still be active.
        //
        // Release it manually.
        if (focusGrab.active) {
            focusGrab.active =
                false;
        }


        // Do NOT hide PopupWindow yet.
        //
        // Keep it alive until the animation is finished.
        closeTimer.restart();
    }


    // =========================================================
    // CLOSE TIMER
    // =========================================================
    //
    // Scale animation:
    //
    //      230 ms
    //
    // Native PopupWindow is hidden slightly afterward.

    Timer {
        id: closeTimer


        interval:
            410


        repeat:
            false


        onTriggered: {
            popup.visible =
                false;


            focusGrab.active =
                false;
        }
    }


    // =========================================================
    // HYPRLAND OUTSIDE-CLICK DETECTION
    // =========================================================
    //
    // PopupWindow's normal:
    //
    //     grabFocus: true
    //
    // immediately hides the PopupWindow when clicking outside.
    //
    // That prevents a closing animation.
    //
    // Instead:
    //
    // outside click
    //      ↓
    // Hyprland clears this focus grab
    //      ↓
    // onCleared
    //      ↓
    // root.close()
    //      ↓
    // reverse animation
    //      ↓
    // 240ms
    //      ↓
    // popup.visible = false

    HyprlandFocusGrab {
        id: focusGrab


        windows: [
            popup
        ]


        onCleared: {
            // Ignore cleared events caused by us manually
            // releasing the grab during an existing close.
            if (
                popup.visible
                && root.contentShown
            ) {
                root.close();
            }
        }
    }


    // =========================================================
    // POPUP WINDOW
    // =========================================================

    PopupWindow {
        id: popup


        // =====================================================
        // SIZE
        // =====================================================

        implicitWidth:
            root.bodyWidth


        implicitHeight:
            root.connectorHeight
            + root.bodyHeight


        color:
            "transparent"


        visible:
            false


        // =====================================================
        // IMPORTANT
        // =====================================================
        //
        // MUST be false.
        //
        // If this is true, PopupWindow itself hides immediately
        // when clicking outside and bypasses close().
        //
        // HyprlandFocusGrab above handles outside clicks.

        grabFocus:
            false


        // =====================================================
        // ANCHOR
        // =====================================================

        anchor.item:
            root.anchorItem


        anchor.edges:
            Edges.Bottom
            | Edges.Right


        anchor.gravity:
            Edges.Bottom
            | Edges.Left


        anchor.adjustment:
            PopupAdjustment.SlideX
            | PopupAdjustment.SlideY


        anchor.margins.top:
            0


        // =====================================================
        // WINDOW VISIBILITY
        // =====================================================

        onVisibleChanged: {
            if (!visible) {

                // Reset all state if the native window is
                // somehow closed externally.
                root.contentShown =
                    false;


                focusGrab.active =
                    false;
            }
        }


        // =====================================================
        // ANIMATED CONTENT
        // =====================================================

        Item {
            id: animatedContent


            anchors.fill:
                parent


            // Popup expands from the Control widget,
            // which is on the top-right.
            transformOrigin:
                Item.TopRight


            // -------------------------------------------------
            // SCALE
            // -------------------------------------------------

            scale:
                root.contentShown
                ? 1.0
                : 0.10


            // -------------------------------------------------
            // OPACITY
            // -------------------------------------------------

            opacity:
                root.contentShown
                ? 1.0
                : 0.0


            // =================================================
            // SCALE ANIMATION
            // =================================================
            //
            // OPEN:
            //
            //     0.10 → 1.0
            //     OutCubic
            //
            // CLOSE:
            //
            //     1.0 → 0.10
            //     InCubic

            Behavior on scale {
                NumberAnimation {
                    duration:
                        root.contentShown
                        ? 400
                        : 230


                    easing.type:
                        root.contentShown
                        ? Easing.OutCubic
                        : Easing.InCubic
                }
            }


            // =================================================
            // OPACITY ANIMATION
            // =================================================

            Behavior on opacity {
                NumberAnimation {
                    duration:
                        root.contentShown
                        ? 350
                        : 145


                    easing.type:
                        root.contentShown
                        ? Easing.OutCubic
                        : Easing.InCubic
                }
            }


            // =================================================
            // OUTER SHELL
            // =================================================

            Shape {
                id: outerShell


                anchors.fill:
                    parent


                preferredRendererType:
                    Shape.CurveRenderer


                ShapePath {
                    strokeColor:
                        "transparent"


                    fillColor:
                        root.outerColour


                    // =========================================
                    // CONNECTOR TOP-LEFT
                    // =========================================

                    startX:
                        root.connectorLeft


                    startY:
                        0


                    // =========================================
                    // CONNECTOR TOP
                    // =========================================

                    PathLine {
                        x:
                            animatedContent.width


                        y:
                            0
                    }


                    // =========================================
                    // RIGHT SIDE
                    // =========================================

                    PathLine {
                        x:
                            animatedContent.width


                        y:
                            animatedContent.height
                            - root.outerRadius
                    }


                    // =========================================
                    // BOTTOM-RIGHT
                    // =========================================

                    PathQuad {
                        controlX:
                            animatedContent.width


                        controlY:
                            animatedContent.height


                        x:
                            animatedContent.width
                            - root.outerRadius


                        y:
                            animatedContent.height
                    }


                    // =========================================
                    // BOTTOM EDGE
                    // =========================================

                    PathLine {
                        x:
                            root.outerRadius


                        y:
                            animatedContent.height
                    }


                    // =========================================
                    // BOTTOM-LEFT
                    // =========================================

                    PathQuad {
                        controlX:
                            0


                        controlY:
                            animatedContent.height


                        x:
                            0


                        y:
                            animatedContent.height
                            - root.outerRadius
                    }


                    // =========================================
                    // LEFT SIDE
                    // =========================================

                    PathLine {
                        x:
                            0


                        y:
                            root.connectorHeight
                            + root.outerRadius
                    }


                    // =========================================
                    // BODY TOP-LEFT
                    // =========================================

                    PathQuad {
                        controlX:
                            0


                        controlY:
                            root.connectorHeight


                        x:
                            root.outerRadius


                        y:
                            root.connectorHeight
                    }


                    // =========================================
                    // BODY TOP
                    // =========================================

                    PathLine {
                        x:
                            root.connectorLeft


                        y:
                            root.connectorHeight
                    }


                    // =========================================
                    // CONNECTOR LEFT
                    // =========================================
                    //
                    // Sharp 90 degree corner.

                    PathLine {
                        x:
                            root.connectorLeft


                        y:
                            0
                    }
                }
            }


            // =================================================
            // INNER DARK BODY
            // =================================================

            Rectangle {
                id: innerBackground


                x:
                    root.innerMargin


                y:
                    root.connectorHeight
                    + root.innerMargin


                width:
                    parent.width
                    - root.innerMargin * 2


                height:
                    root.bodyHeight
                    - root.innerMargin * 2


                radius:
                    root.outerRadius
                    - 7


                color:
                    root.innerColour


                border.width:
                    1


                border.color:
                    Qt.rgba(
                        Colours.surfaceVariant.r,
                        Colours.surfaceVariant.g,
                        Colours.surfaceVariant.b,
                        0.20
                    )


                antialiasing:
                    true


                // =============================================
                // CONTROL CENTER CONTENT
                // =============================================

                RowLayout {
                    anchors.fill:
                        parent


                    anchors.margins:
                        14


                    spacing:
                        14


                    // // =========================================
                    // // LEFT TAB RAIL
                    // // =========================================

                    // Rectangle {
                    //     id: tabRail


                    //     Layout.preferredWidth:
                    //         62


                    //     Layout.fillHeight:
                    //         true


                    //     radius:
                    //         width / 2


                    //     color:
                    //         "transparent"


                    //     border.width:
                    //         3


                    //     border.color:
                    //         Colours.surfaceVariant


                    //     ColumnLayout {
                    //         anchors {
                    //             top:
                    //                 parent.top


                    //             horizontalCenter:
                    //                 parent.horizontalCenter


                    //             topMargin:
                    //                 18
                    //         }


                    //         spacing:
                    //             10


                    //         Repeater {
                    //             model:
                    //                 root.pages


                    //             delegate: Rectangle {
                    //                 required property int index
                    //                 required property var modelData


                    //                 readonly property bool selected:
                    //                     root.currentPage
                    //                     === modelData.key


                    //                 Layout.preferredWidth:
                    //                     44


                    //                 Layout.preferredHeight:
                    //                     54


                    //                 radius:
                    //                     12


                    //                 color:
                    //                     selected
                    //                     ? Qt.rgba(
                    //                         Colours.surfaceVariant.r,
                    //                         Colours.surfaceVariant.g,
                    //                         Colours.surfaceVariant.b,
                    //                         0.65
                    //                     )
                    //                     : "transparent"


                    //                 IconImage {
                    //                     anchors.centerIn:
                    //                         parent


                    //                     implicitWidth:
                    //                         24


                    //                     implicitHeight:
                    //                         24


                    //                     source:
                    //                         Quickshell.iconPath(
                    //                             modelData.icon
                    //                         )
                    //                 }


                    //                 MouseArea {
                    //                     anchors.fill:
                    //                         parent


                    //                     cursorShape:
                    //                         Qt.PointingHandCursor


                    //                     onClicked: {
                    //                         root.currentPage =
                    //                             modelData.key;
                    //                     }
                    //                 }
                    //             }
                    //         }
                    //     }
                    // }


                    // =========================================
                    // PAGE AREA
                    // =========================================

                    Item {
                        Layout.fillWidth:
                            true


                        Layout.fillHeight:
                            true


                        StackLayout {
                            anchors.fill:
                                parent


                            currentIndex:
                                root.pageIndex(
                                    root.currentPage
                                )


                            // =================================
                            // NOTIFICATIONS
                            // =================================

                            Item {
                                Text {
                                    anchors.centerIn:
                                        parent


                                    text:
                                        "Notifications"


                                    color:
                                        Colours.text


                                    font.family:
                                        Theme.fontFamily


                                    font.pixelSize:
                                        18
                                }
                            }


                            // =================================
                            // WI-FI
                            // =================================

                            Item {
                                Text {
                                    anchors.centerIn:
                                        parent


                                    text:
                                        "Wi-Fi"


                                    color:
                                        Colours.text


                                    font.family:
                                        Theme.fontFamily


                                    font.pixelSize:
                                        18
                                }
                            }


                            // =================================
                            // MICROPHONE
                            // =================================

                            Item {
                                Text {
                                    anchors.centerIn:
                                        parent


                                    text:
                                        "Microphone"


                                    color:
                                        Colours.text


                                    font.family:
                                        Theme.fontFamily


                                    font.pixelSize:
                                        18
                                }
                            }


                            // =================================
                            // VOLUME
                            // =================================

                            VolumeTab {
                            }
                        }
                    }
                }
            }
        }
    }
}