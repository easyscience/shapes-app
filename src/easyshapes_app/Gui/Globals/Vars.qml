// SPDX-FileCopyrightText: 2024 EasyApp contributors
// SPDX-License-Identifier: BSD-3-Clause
// © 2024 Contributors to the EasyApp project <https://github.com/easyscience/EasyApp>

pragma Singleton

import QtQuick
import QtCore

import EasyApplication.Gui.Globals as EaGlobals
import EasyApplication.Gui.Style as EaStyle


// GUI state shared by files that can't reach each other (a sidebar
// group and a main-area tab), and kept while a page is built anew;
// some of it also between launches.
QtObject {
    id: vars

    // Structure viewer: the 3D view's background, by the picker's
    // index (Theme, Black, White, Grey 50%)
    property int structureBackground: 0
    // Structure viewer: the light on the atoms, by the picker's index
    // (Default, Volumetric, Vol-tint, Hygge, Outline)
    property int structureLighting: 0
    // Structure viewer: the slab follows the slider while it is
    // dragged, not on release only
    property bool structureContinuousUpdate: false
    // Structure viewer: the atoms stay loaded while the tab is hidden;
    // passed on to the backend
    property bool structureKeepLoaded: false
    // Structure viewer: bonds drawn between the atoms; passed on to the
    // backend
    property bool structureShowBonds: false

    // Scattering: the curves' colours, for the list's swatches, the
    // chart's lines and its legend. A categorical palette checked for
    // colour-blind separation, with its own steps for the dark theme. A
    // 9th hue would not stay apart from the others: past the 8th, grey
    readonly property var scatteringColors: EaStyle.Colors.isDarkPalette
        ? ['#3987e5', '#d95926', '#199e70', '#c98500', '#d55181', '#008300', '#9085e9', '#e66767']
        : ['#2a78d6', '#eb6834', '#1baf7a', '#eda100', '#e87ba4', '#008300', '#6250d6', '#e34948']
    // Each listed curve's place in scatteringColors, by its name; -1 is
    // grey. Kept while the curve is listed, so removing one leaves the
    // others' colours alone. Not kept between launches
    property var scatteringColorIndex: ({})

    function scatteringColor(name) {
        return scatteringColors[scatteringColorIndex[name]] ?? '#898781'
    }

    // A new curve, or a grey one, takes the first free colour
    function _assignScatteringColors() {
        const curves = BackendWrapper.scatteringCurves
        const names = []
        for (let row = 0; curves && row < curves.count; ++row)
            names.push(curves.get(row).name)
        const assigned = {}
        for (const name of names) {
            if (scatteringColorIndex[name] >= 0)
                assigned[name] = scatteringColorIndex[name]
        }
        for (const name of names) {
            if (name in assigned)
                continue
            const taken = Object.values(assigned)
            assigned[name] = scatteringColors.findIndex((_, index) => !taken.includes(index))
        }
        scatteringColorIndex = assigned
    }

    // Another project with as many curves comes as dataChanged
    property Connections _curvesWatch: Connections {
        target: BackendWrapper.scatteringCurves
        function onDataChanged() { vars._assignScatteringColors() }
        function onModelReset() { vars._assignScatteringColors() }
        function onRowsInserted() { vars._assignScatteringColors() }
        function onRowsRemoved() { vars._assignScatteringColors() }
    }
    Component.onCompleted: _assignScatteringColors()
    // Scattering view: each further shown curve is drawn this many decades
    // lower, on the chart only. Off at first, not kept between launches
    property bool scatteringStaggered: false
    property real scatteringStaggerDecades: 1.0
    // Scattering view's Export as PNG: the Scattering tab saves its chart
    // and legend to path, once the page has switched to it
    signal scatteringPngRequested(string path)

    // Both viewers, the Sample model's and the Analysis page's, take them
    onStructureKeepLoadedChanged: {
        BackendWrapper.structureViewSetKeepLoaded(structureKeepLoaded)
        BackendWrapper.stageViewSetKeepLoaded(structureKeepLoaded)
    }
    onStructureShowBondsChanged: {
        BackendWrapper.structureViewSetShowBonds(structureShowBonds)
        BackendWrapper.stageViewSetShowBonds(structureShowBonds)
    }

    // The checkboxes are kept between launches, in the app's settings
    // file, as the Shape view's are
    property Settings _settings: Settings {
        location: EaGlobals.Vars.settingsFile
        category: 'SampleModel.StructureViewer'
        property alias continuousUpdate: vars.structureContinuousUpdate
        property alias keepLoaded: vars.structureKeepLoaded
        property alias showBonds: vars.structureShowBonds
    }
}
