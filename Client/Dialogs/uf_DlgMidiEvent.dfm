inherited frmDlgMidiEvent: TfrmDlgMidiEvent
  Caption = 'Midi event settings'
  ClientHeight = 400
  ClientWidth = 307
  OnShow = FormShow
  ExplicitWidth = 313
  ExplicitHeight = 428
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnl_2: TPanel [0]
    Top = 367
    Width = 307
    TabOrder = 0
    ExplicitTop = 367
    ExplicitWidth = 307
    inherited btn_ok: TButton
      Left = 153
      OnClick = btn_okClick
      ExplicitLeft = 153
    end
    inherited btn_cancel: TButton
      Left = 229
      ExplicitLeft = 229
    end
  end
  inherited pnl_1: TPanel [1]
    Top = 365
    Width = 307
    TabOrder = 1
    ExplicitTop = 365
    ExplicitWidth = 307
  end
  object pnlOptions: TPanel
    Left = 0
    Top = 81
    Width = 307
    Height = 194
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 2
    object Label1: TLabel
      Left = 4
      Top = 32
      Width = 30
      Height = 13
      Caption = 'Mode:'
    end
    object lblDmxChannel: TLabel
      Left = 4
      Top = 106
      Width = 164
      Height = 13
      Caption = 'DMX-Channel (Universe.Channel):'
    end
    object lblDmxChannel2: TLabel
      Left = 4
      Top = 148
      Width = 173
      Height = 13
      Caption = 'DMX-Channel 2 (Universe.Channel):'
    end
    object cbAutoNoteOff: TCheckBox
      Left = 4
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Auto note off'
      TabOrder = 0
    end
    object edtDmxChannel: TEdit
      Left = 4
      Top = 124
      Width = 121
      Height = 21
      MaxLength = 6
      TabOrder = 1
    end
    object edtDmxChannel2: TEdit
      Left = 4
      Top = 168
      Width = 121
      Height = 21
      MaxLength = 6
      TabOrder = 2
    end
    object rbFaderEmulation: TRadioButton
      Left = 8
      Top = 68
      Width = 253
      Height = 17
      Caption = 'Encoder mode emulates Fader'
      TabOrder = 3
      OnClick = ModeClickDmxChannel2Change
    end
    object rbNormalMode: TRadioButton
      Left = 8
      Top = 50
      Width = 213
      Height = 17
      Caption = 'Normal mode (Fader/Button)'
      TabOrder = 4
      OnClick = ModeClickDmxChannel2Change
    end
    object rbTwoChannelMode: TRadioButton
      Left = 8
      Top = 86
      Width = 277
      Height = 17
      Caption = 'Encoder as two buttons (requires two DMX channels)'
      TabOrder = 5
      OnClick = ModeClickDmxChannel2Change
    end
  end
  object pnlEvent: TPanel
    Left = 0
    Top = 0
    Width = 307
    Height = 81
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 3
    Visible = False
    object Label2: TLabel
      Left = 4
      Top = 4
      Width = 54
      Height = 13
      Caption = 'Midi-Event:'
    end
    object Label4: TLabel
      Left = 159
      Top = 20
      Width = 43
      Height = 13
      Caption = 'Channel:'
    end
    object Label5: TLabel
      Left = 211
      Top = 20
      Width = 22
      Height = 13
      Caption = 'Key:'
    end
    object Label6: TLabel
      Left = 4
      Top = 65
      Width = 41
      Height = 13
      Caption = 'Options:'
    end
    object Label7: TLabel
      Left = 8
      Top = 20
      Width = 28
      Height = 13
      Caption = 'Type:'
    end
    object ComboBox1: TComboBox
      Left = 8
      Top = 38
      Width = 145
      Height = 21
      Style = csDropDownList
      TabOrder = 0
    end
    object Edit1: TEdit
      Left = 159
      Top = 38
      Width = 46
      Height = 21
      TabOrder = 1
      Text = 'Edit1'
    end
    object Edit2: TEdit
      Left = 211
      Top = 38
      Width = 66
      Height = 21
      TabOrder = 2
      Text = 'Edit2'
    end
  end
  object pnlMonitor: TPanel
    Left = 0
    Top = 275
    Width = 307
    Height = 90
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 4
    Visible = False
    object Label3: TLabel
      Left = 4
      Top = 4
      Width = 62
      Height = 13
      Caption = 'Midi-Monitor:'
    end
  end
end
