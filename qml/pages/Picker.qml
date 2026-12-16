/*
 * Copyright (C) 2026 - Timo Könnecke <github.com/moWerk>
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program. If not, see <http://www.gnu.org/licenses/>.
 */

import QtQuick 2.6
import Sailfish.Silica 1.0

// A ComboBox that behaves like Rustrx's choice boxes: a tap opens the list, and press,
// hold, drag to a choice (it lights up) and release picks it, as a list item's menu does.
// The list always opens inline below the box, never as a separate page (Silica would push
// one past five choices); the page scrolls while it is open. Silica's ComboBox opens only
// on a click: the drag goes through the ContextMenu's own highlighting and activation
// (_highlightMenuItem, _activatedMenuItem, _contentColumn), checked before use, so a
// Silica without them keeps the tap. The shown choice follows selectedIndex, also when
// the list itself changes (another category).
ComboBox {
    id: picker

    property var model: []
    property int selectedIndex: 0
    signal picked(int index)

    // the ComboBox sets currentIndex itself on a pick, which would break a binding
    currentIndex: selectedIndex
    onSelectedIndexChanged: currentIndex = selectedIndex
    onModelChanged: currentIndex = selectedIndex

    menu: ContextMenu {
        Repeater {
            model: picker.model
            MenuItem {
                text: modelData
                onClicked: picker.picked(index)
            }
        }
    }

    readonly property bool _canDrag: !!menu && typeof menu._highlightMenuItem === "function"
                                     && typeof menu._activatedMenuItem === "function" && !!menu._contentColumn

    highlighted: hold.pressed && hold.containsMouse && !hold.dragging

    function _openChoices() { menu.open(picker) }

    MouseArea {
        id: hold
        property bool dragging
        // the box's own line, not the list opened under it
        anchors { left: parent.left; right: parent.right; top: parent.top }
        height: picker.contentItem.height
        // an open list takes its taps itself
        enabled: picker.enabled && (!picker._menuOpen || dragging)
        // the page may scroll until the list is held
        preventStealing: dragging

        onClicked: if (!dragging) picker._openChoices()
        onPressAndHold: {
            if (!picker._canDrag) { picker._openChoices(); return }
            dragging = true
            picker._openChoices()
        }
        onPositionChanged: {
            if (!dragging) return
            var p = mapToItem(picker.menu, mouse.x, mouse.y)
            picker.menu._highlightMenuItem(p.y - picker.menu._contentColumn.y)
        }
        onReleased: {
            if (!dragging) return
            dragging = false
            if (picker.menu._highlightedItem)
                picker.menu._activatedMenuItem(picker.menu._highlightedItem)
        }
        onCanceled: dragging = false
    }
}
