inherited frmDlgProject: TfrmDlgProject
  Caption = 'Project settings'
  ClientHeight = 291
  ClientWidth = 569
  OnCreate = FormCreate
  ExplicitWidth = 575
  ExplicitHeight = 319
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnl_1: TPanel
    Top = 256
    Width = 569
    TabOrder = 1
    ExplicitTop = 256
    ExplicitWidth = 569
  end
  inherited pnl_2: TPanel
    Top = 258
    Width = 569
    TabOrder = 2
    ExplicitTop = 258
    ExplicitWidth = 569
    inherited btn_ok: TButton
      Left = 413
      OnClick = btn_okClick
      ExplicitLeft = 413
    end
    inherited btn_cancel: TButton
      Left = 489
      ExplicitLeft = 489
    end
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 569
    Height = 256
    ActivePage = TabSheet1
    Align = alClient
    TabOrder = 0
    object TabSheet1: TTabSheet
      Caption = 'Art-Net'
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object lblSubnet: TLabel
        Left = 351
        Top = -1
        Width = 87
        Height = 13
        Caption = 'Subnet (Hex 0-F):'
      end
      object lblNetowrk: TLabel
        Left = 224
        Top = -1
        Width = 121
        Height = 13
        Caption = 'Network (decimal 0-127):'
      end
      object lblTargetIp: TLabel
        Left = 25
        Top = -1
        Width = 86
        Height = 13
        Caption = 'Art-Net target IP:'
      end
      object lblTargetUniverse: TLabel
        Left = 450
        Top = -1
        Width = 95
        Height = 13
        Caption = 'Universe (Hex 0-F):'
      end
      object edtTargetNetwork1: TEdit
        Tag = 1
        Left = 224
        Top = 15
        Width = 121
        Height = 21
        MaxLength = 3
        NumbersOnly = True
        TabOrder = 2
      end
      object edtTargetSubnet1: TEdit
        Tag = 1
        Left = 351
        Top = 15
        Width = 93
        Height = 21
        MaxLength = 1
        TabOrder = 3
      end
      object edtTargetUniverse1: TEdit
        Tag = 1
        Left = 450
        Top = 15
        Width = 106
        Height = 21
        MaxLength = 1
        TabOrder = 4
      end
      object edtTargetIp1: TComboBox
        Tag = 1
        Left = 25
        Top = 15
        Width = 193
        Height = 21
        ItemIndex = 0
        TabOrder = 1
        Text = '<not used>'
        OnDropDown = edtTargetIpDropDown
        OnSelect = edtTargetIpSelect
        Items.Strings = (
          '<not used>'
          'Broadcast 2.255.255.255 0:0:0'
          'Broadcast 10.255.255.255 0:0:0')
      end
      object edtBomacUniverse1: TEdit
        Tag = 1
        Left = 3
        Top = 15
        Width = 16
        Height = 21
        Color = clBtnFace
        ReadOnly = True
        TabOrder = 0
        Text = '1'
      end
      object edtTargetNetwork2: TEdit
        Tag = 2
        Left = 224
        Top = 42
        Width = 121
        Height = 21
        MaxLength = 3
        NumbersOnly = True
        TabOrder = 7
      end
      object edtTargetSubnet2: TEdit
        Tag = 2
        Left = 351
        Top = 42
        Width = 93
        Height = 21
        MaxLength = 1
        TabOrder = 8
      end
      object edtTargetUniverse2: TEdit
        Tag = 2
        Left = 450
        Top = 42
        Width = 106
        Height = 21
        MaxLength = 1
        TabOrder = 9
      end
      object edtTargetIp2: TComboBox
        Tag = 2
        Left = 25
        Top = 42
        Width = 193
        Height = 21
        ItemIndex = 0
        TabOrder = 6
        Text = '<not used>'
        OnDropDown = edtTargetIpDropDown
        OnSelect = edtTargetIpSelect
        Items.Strings = (
          '<not used>'
          'Broadcast 2.255.255.255 0:0:0'
          'Broadcast 10.255.255.255 0:0:0')
      end
      object edtBomacUniverse2: TEdit
        Tag = 2
        Left = 3
        Top = 42
        Width = 16
        Height = 21
        Color = clBtnFace
        ReadOnly = True
        TabOrder = 5
        Text = '2'
      end
      object edtTargetIp3: TComboBox
        Tag = 3
        Left = 25
        Top = 69
        Width = 193
        Height = 21
        ItemIndex = 0
        TabOrder = 11
        Text = '<not used>'
        OnDropDown = edtTargetIpDropDown
        OnSelect = edtTargetIpSelect
        Items.Strings = (
          '<not used>'
          'Broadcast 2.255.255.255 0:0:0'
          'Broadcast 10.255.255.255 0:0:0')
      end
      object edtTargetIp4: TComboBox
        Tag = 4
        Left = 25
        Top = 96
        Width = 193
        Height = 21
        ItemIndex = 0
        TabOrder = 16
        Text = '<not used>'
        OnDropDown = edtTargetIpDropDown
        OnSelect = edtTargetIpSelect
        Items.Strings = (
          '<not used>'
          'Broadcast 2.255.255.255 0:0:0'
          'Broadcast 10.255.255.255 0:0:0')
      end
      object edtTargetSubnet4: TEdit
        Tag = 4
        Left = 351
        Top = 96
        Width = 93
        Height = 21
        MaxLength = 1
        TabOrder = 18
      end
      object edtTargetUniverse4: TEdit
        Tag = 4
        Left = 450
        Top = 96
        Width = 106
        Height = 21
        MaxLength = 1
        TabOrder = 19
      end
      object edtBomacUniverse4: TEdit
        Tag = 4
        Left = 3
        Top = 96
        Width = 16
        Height = 21
        Color = clBtnFace
        ReadOnly = True
        TabOrder = 15
        Text = '4'
      end
      object edtTargetNetwork3: TEdit
        Tag = 3
        Left = 224
        Top = 69
        Width = 121
        Height = 21
        MaxLength = 3
        NumbersOnly = True
        TabOrder = 12
      end
      object edtTargetSubnet3: TEdit
        Tag = 3
        Left = 351
        Top = 69
        Width = 93
        Height = 21
        MaxLength = 1
        TabOrder = 13
      end
      object edtTargetUniverse3: TEdit
        Tag = 3
        Left = 450
        Top = 69
        Width = 106
        Height = 21
        MaxLength = 1
        TabOrder = 14
      end
      object edtBomacUniverse3: TEdit
        Tag = 3
        Left = 3
        Top = 69
        Width = 16
        Height = 21
        Color = clBtnFace
        ReadOnly = True
        TabOrder = 10
        Text = '3'
      end
      object edtTargetNetwork4: TEdit
        Tag = 4
        Left = 224
        Top = 96
        Width = 121
        Height = 21
        MaxLength = 3
        NumbersOnly = True
        TabOrder = 17
      end
      object edtTargetNetwork5: TEdit
        Tag = 5
        Left = 224
        Top = 123
        Width = 121
        Height = 21
        MaxLength = 3
        NumbersOnly = True
        TabOrder = 22
      end
      object edtTargetSubnet5: TEdit
        Tag = 5
        Left = 351
        Top = 123
        Width = 93
        Height = 21
        MaxLength = 1
        TabOrder = 23
      end
      object edtTargetUniverse5: TEdit
        Tag = 5
        Left = 450
        Top = 123
        Width = 106
        Height = 21
        MaxLength = 1
        TabOrder = 24
      end
      object edtTargetIp5: TComboBox
        Tag = 5
        Left = 25
        Top = 123
        Width = 193
        Height = 21
        ItemIndex = 0
        TabOrder = 21
        Text = '<not used>'
        OnDropDown = edtTargetIpDropDown
        OnSelect = edtTargetIpSelect
        Items.Strings = (
          '<not used>'
          'Broadcast 2.255.255.255 0:0:0'
          'Broadcast 10.255.255.255 0:0:0')
      end
      object edtBomacUniverse5: TEdit
        Tag = 5
        Left = 3
        Top = 123
        Width = 16
        Height = 21
        Color = clBtnFace
        ReadOnly = True
        TabOrder = 20
        Text = '5'
      end
      object edtTargetNetwork6: TEdit
        Tag = 6
        Left = 224
        Top = 150
        Width = 121
        Height = 21
        MaxLength = 3
        NumbersOnly = True
        TabOrder = 27
      end
      object edtTargetSubnet6: TEdit
        Tag = 6
        Left = 351
        Top = 150
        Width = 93
        Height = 21
        MaxLength = 1
        TabOrder = 28
      end
      object edtTargetUniverse6: TEdit
        Tag = 6
        Left = 450
        Top = 150
        Width = 106
        Height = 21
        MaxLength = 1
        TabOrder = 29
      end
      object edtTargetIp6: TComboBox
        Tag = 6
        Left = 25
        Top = 150
        Width = 193
        Height = 21
        ItemIndex = 0
        TabOrder = 26
        Text = '<not used>'
        OnDropDown = edtTargetIpDropDown
        OnSelect = edtTargetIpSelect
        Items.Strings = (
          '<not used>'
          'Broadcast 2.255.255.255 0:0:0'
          'Broadcast 10.255.255.255 0:0:0')
      end
      object edtBomacUniverse6: TEdit
        Tag = 6
        Left = 3
        Top = 150
        Width = 16
        Height = 21
        Color = clBtnFace
        ReadOnly = True
        TabOrder = 25
        Text = '6'
      end
      object edtTargetNetwork7: TEdit
        Tag = 7
        Left = 224
        Top = 177
        Width = 121
        Height = 21
        MaxLength = 3
        NumbersOnly = True
        TabOrder = 32
      end
      object edtTargetSubnet7: TEdit
        Tag = 7
        Left = 351
        Top = 177
        Width = 93
        Height = 21
        MaxLength = 1
        TabOrder = 33
      end
      object edtTargetUniverse7: TEdit
        Tag = 7
        Left = 450
        Top = 177
        Width = 106
        Height = 21
        MaxLength = 1
        TabOrder = 34
      end
      object edtTargetIp7: TComboBox
        Tag = 7
        Left = 25
        Top = 177
        Width = 193
        Height = 21
        ItemIndex = 0
        TabOrder = 31
        Text = '<not used>'
        OnDropDown = edtTargetIpDropDown
        OnSelect = edtTargetIpSelect
        Items.Strings = (
          '<not used>'
          'Broadcast 2.255.255.255 0:0:0'
          'Broadcast 10.255.255.255 0:0:0')
      end
      object edtBomacUniverse7: TEdit
        Tag = 7
        Left = 3
        Top = 177
        Width = 16
        Height = 21
        Color = clBtnFace
        ReadOnly = True
        TabOrder = 30
        Text = '7'
      end
      object edtTargetNetwork8: TEdit
        Tag = 8
        Left = 224
        Top = 204
        Width = 121
        Height = 21
        MaxLength = 3
        NumbersOnly = True
        TabOrder = 37
      end
      object edtTargetSubnet8: TEdit
        Tag = 8
        Left = 351
        Top = 204
        Width = 93
        Height = 21
        MaxLength = 1
        TabOrder = 38
      end
      object edtTargetUniverse8: TEdit
        Tag = 8
        Left = 450
        Top = 204
        Width = 106
        Height = 21
        MaxLength = 1
        TabOrder = 39
      end
      object edtTargetIp8: TComboBox
        Tag = 8
        Left = 25
        Top = 204
        Width = 193
        Height = 21
        ItemIndex = 0
        TabOrder = 36
        Text = '<not used>'
        OnDropDown = edtTargetIpDropDown
        OnSelect = edtTargetIpSelect
        Items.Strings = (
          '<not used>'
          'Broadcast 2.255.255.255 0:0:0'
          'Broadcast 10.255.255.255 0:0:0')
      end
      object edtBomacUniverse8: TEdit
        Tag = 8
        Left = 3
        Top = 204
        Width = 16
        Height = 21
        Color = clBtnFace
        ReadOnly = True
        TabOrder = 35
        Text = '8'
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Special'
      ImageIndex = 1
      OnShow = TabSheet2Show
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Label3: TLabel
        Left = 3
        Top = 4
        Width = 153
        Height = 13
        Caption = 'Art-Net local IP (normal empty):'
      end
      object edtLocalIp: TEdit
        Left = 3
        Top = 23
        Width = 121
        Height = 21
        MaxLength = 15
        TabOrder = 0
      end
    end
  end
  object BalloonHint1: TBalloonHint
    Delay = 0
    HideAfter = 10000
    Left = 316
    Top = 104
  end
  object BalloonHint2: TBalloonHint
    HideAfter = 10000
    Left = 376
    Top = 104
  end
end
