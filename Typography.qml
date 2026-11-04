pragma Singleton
import QtQuick

QtObject {
    readonly property font icons: Qt.font({
        family: "FiraCode Nerd Font",
        pixelSize: 16,
        weight: Font.Bold
    })

    readonly property font standardText: Qt.font({
        family: "FiraCode Nerd Font",
        pixelSize: 12,
        weight: Font.Bold
    })

    readonly property font terminalText: Qt.font({
        family: "Adwaita Mono",
        pixelSize: 12,
        weight: Font.Bold,
        letterSpacing: 2
    })

    readonly property font numericText: Qt.font({
        family: "FreeSerif",
        pixelSize: 12,
        weight: Font.Bold,
        letterSpacing: 0
    })
}
