# MIDI to Art-Net Converter

**MAC** is a Windows desktop application that maps MIDI input to Art-Net/DMX for lighting consoles, dimmers, effects units, and other Art-Net nodes.

The application supports multiple MIDI devices, maps Note and Control Change (CC) events to DMX channels, and can send up to eight Art-Net universes. Projects can be saved and loaded as `.miar` files.

## Features

- MIDI Note On/Off and CC input
- Multiple MIDI input devices
- Mapping to up to eight Art-Net universes
- Art-Net unicast, broadcast, and node discovery
- Automatic learning of MIDI controls
- Normal, fader-emulation, and two-channel event modes
- Optional SysEx initialization for MIDI devices
- XML-based project files (`*.miar`)
- Windows 32-bit VCL user interface

## Requirements

- Windows with MIDI input devices
- A network interface for Art-Net traffic
- An Art-Net-compatible lighting console, node, or software
- A network address in the `2.x.x.x` or `10.x.x.x` ranges for Art-Net broadcast discovery

## Quick start

1. Connect your MIDI controller.
2. Start **MIDI to Art-Net Converter**.
3. Choose **File > New** to create a project.
4. Configure the local network interface and the target IP for one or more universes.
5. Use **MIDI Devices > Add Device** to add a connected MIDI controller.
6. Enable MIDI learn, then operate a button, fader, knob, or encoder.
7. Disable learn after the controls have been added.
8. Edit any event to assign or change its DMX universe and channel.
9. Save the project with **File > Save** or **File > Save As**.

## Universe configuration

Each project can use up to eight universes. A universe can be disabled or sent to a specific IP address:

- **Broadcast** for the configured Art-Net network range
- **Unicast** to a specific Art-Net node
- **Multicast** when supported by the target network

The network, subnet, and universe fields map the project universe to the Art-Net universe identifier used by the destination.

## Event modes

When an event is created or edited, one of these modes can be selected:

- **Normal:** maps one MIDI value to one DMX channel.
- **Fader emulation:** smooths or repeats encoder input so it behaves like a fader.
- **Two-channel mode:** maps an encoder's left and right turns to separate DMX channels.

The application also supports an automatic Note-Off event and SysEx strings for initializing a MIDI device.

## Documentation

The detailed manual is available in [docs/Manual.odt](docs/Manual.odt).

## Building from source

The source is an Embarcadero Delphi VCL application targeting 32-bit Windows.

1. Install a compatible Delphi IDE with the VCL components and packages required by the project.
2. Open `Client/MidiToArtnet.dproj`.
3. Resolve any third-party component dependencies, such as FastMM and VirtualTree.
4. Build the **Release/Win32** configuration.
5. Run `Client/bin/MidiToArtnet.exe`.

The project uses Windows multimedia APIs, Delphi Indy components, MSXML, and FastMM. It is not a standalone cross-platform application.
