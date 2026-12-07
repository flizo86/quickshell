import QtQuick
import Quickshell
import "Panels"

ShellRoot {
    Variants {
        model: Quickshell.screens

        delegate: Component {
            Item {
                MediaDeck {}
                ControlCenter {}
            }
        }
    }
}