object frmDlgBasic: TfrmDlgBasic
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'frmDlgBasic'
  ClientHeight = 301
  ClientWidth = 564
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object pnl_1: TPanel
    Left = 0
    Top = 266
    Width = 564
    Height = 2
    Align = alBottom
    BevelOuter = bvLowered
    TabOrder = 0
    ExplicitTop = 270
  end
  object pnl_2: TPanel
    Left = 0
    Top = 268
    Width = 564
    Height = 33
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 1
    DesignSize = (
      564
      33)
    object btn_ok: TButton
      Left = 410
      Top = 4
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = '&Ok'
      Default = True
      ModalResult = 1
      TabOrder = 0
    end
    object btn_cancel: TButton
      Left = 486
      Top = 4
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Cancel = True
      Caption = '&Cancel'
      ModalResult = 2
      TabOrder = 1
    end
  end
end
