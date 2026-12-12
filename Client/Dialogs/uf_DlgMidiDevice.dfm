inherited frmDlgMidiDevice: TfrmDlgMidiDevice
  Caption = 'MIDI device'
  ClientHeight = 279
  ClientWidth = 561
  ExplicitWidth = 567
  ExplicitHeight = 307
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel [0]
    Left = 4
    Top = 4
    Width = 56
    Height = 13
    Caption = 'Midi device:'
  end
  object lblSysEx: TLabel [1]
    Left = 4
    Top = 44
    Width = 108
    Height = 13
    Caption = 'SysEx for initialization:'
  end
  inherited pnl_1: TPanel
    Top = 244
    Width = 561
    TabOrder = 2
    ExplicitTop = 244
    ExplicitWidth = 561
  end
  inherited pnl_2: TPanel
    Top = 246
    Width = 561
    TabOrder = 3
    ExplicitTop = 246
    ExplicitWidth = 561
    inherited btn_ok: TButton
      Left = 407
      OnClick = btn_1Click
      ExplicitLeft = 407
    end
    inherited btn_cancel: TButton
      Left = 483
      ExplicitLeft = 483
    end
  end
  object cbo_midi_device: TComboBox
    Left = 4
    Top = 20
    Width = 548
    Height = 21
    Style = csDropDownList
    Anchors = [akLeft, akTop, akRight]
    TabOrder = 0
  end
  object mmoSysEx: TMemo
    Left = 4
    Top = 60
    Width = 549
    Height = 183
    Anchors = [akLeft, akTop, akRight, akBottom]
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Courier New'
    Font.Style = []
    ParentFont = False
    ScrollBars = ssVertical
    TabOrder = 1
    WantReturns = False
  end
end
