unit uc_xml;

interface

uses
  System.SysUtils,
  uc_klassen,
  MSXML2_TLB,
  System.Contnrs,
  System.Classes;

type
  EPersistenceException = Exception;

  TonLicenceCheck = function(project: TMidiArtnetProject):boolean of object;

  TSaveProject = class
  private
    fXMLDokument: IXMLDOMDocument2;

    class procedure InternalSave(XMLDokument: IXMLDOMDocument2; const project: TMidiArtnetProject); static;
  public
    constructor Create(const project: TMidiArtnetProject);
    destructor Destroy(); override;

    procedure Save(const filename: String); overload;
    function Save(): String; overload;
  end;

  TLoadProject = class
  private
    fXMLDokument: IXMLDOMDocument2;

    class procedure LoadProjectVersionBefore4(root: IXMLDOMElement; project: TMidiArtnetProject); static;
    class procedure LoadDevices(deviceList: IXMLDOMNodeList;
      devices: TMidiDevicesList); static;
    class procedure LoadDevice(deviceElement: IXMLDOMElement;
      device: TMidiDevice); static;
    class procedure LoadEvents(eventsListDom: IXMLDOMNodeList;
      eventListe: TMidiEventListe); static;
    class procedure LoadEvent(eventElement: IXMLDOMElement; event: TMidiEvent); static;
    class procedure LoadProject(root: IXMLDOMElement;
      project: TMidiArtnetProject); static;
    class procedure LoadUniverse(deviceElement: IXMLDOMElement;
      project: TMidiArtnetProject); static;
  public
    constructor Create(const filename: String);
    destructor Destroy(); override;

    function Load(): TMidiArtnetProject;
    function Xml(): String;
  end;


implementation

uses
  Winapi.Ole2,
  System.Win.ComObj,
  Midi;

const
// Version 1 - first release
// Version 2 - added AutoMidiOff, TypeHandler
// Version 3 - NetSwitch, SubSwitch
// Version 4 - Multiuniverses
  current_fileversion: cardinal = 4;

{ TSpeichern }

procedure TSaveProject.Save(const filename: String);
begin
  fXMLDokument.save('file://'+filename);
end;

destructor TSaveProject.Destroy;
begin
  fXMLDokument:=nil;
  inherited;
end;

class procedure TSaveProject.InternalSave(XMLDokument: IXMLDOMDocument2; const project: TMidiArtnetProject);
var
  currentElement,
  deviceListElement,
  deviceElement,
  midiEventListElement,
  eventElement,
  universeElement,
  universesElement: IXMLDOMElement;

  universeZaehler,
  gerateZaehler,
  eventZaehler: integer;
begin
  try
    XMLDokument.async := False;
    XMLDokument.resolveExternals := False;
    XMLDokument.loadXML('<?xml version="1.0" encoding="UTF-8"?><MidiArtnet version="'+inttostr(current_fileversion)+'"></MidiArtnet>');

    // Project speichern
    currentElement:=XMLDokument.createElement('LocalIp');
    currentElement.text:=project.LocalIp;
    XMLDokument.documentElement.appendChild(currentElement);

    universesElement:=XMLDokument.createElement('Universes');
    XMLDokument.documentElement.appendChild(universesElement);
    for universeZaehler:=1 to maxUniverses do
    begin
      if project.ArtNetSetting[universeZaehler].isUsed then
      begin
        universeElement:=XMLDokument.createElement('Universe');
        universesElement.appendChild(universeElement);

        currentElement:=XMLDokument.createElement('ID');
        currentElement.text:=IntToStr(universeZaehler);
        universeElement.appendChild(currentElement);

        currentElement:=XMLDokument.createElement('RemoteIp');
        currentElement.text:=project.ArtNetSetting[universeZaehler].RemoteIp;
        universeElement.appendChild(currentElement);

        currentElement:=XMLDokument.createElement('Network');
        currentElement.text:=inttostr(project.ArtNetSetting[universeZaehler].Network);
        universeElement.appendChild(currentElement);

        currentElement:=XMLDokument.createElement('Subnet');
        currentElement.text:=inttostr(project.ArtNetSetting[universeZaehler].Subnet);
        universeElement.appendChild(currentElement);

        currentElement:=XMLDokument.createElement('Universe');
        currentElement.text:=inttostr(project.ArtNetSetting[universeZaehler].Universe);
        universeElement.appendChild(currentElement);
      end;
    end;

    // wenn vorhanden Midi devices.
    if project.MidiDevices.count>0 then
    begin
      deviceListElement:=XMLDokument.createElement('MidiDevices');
      XMLDokument.documentElement.appendChild(deviceListElement);

      // jetzt jedes gerät
      for gerateZaehler:=0 to project.MidiDevices.Count - 1 do
      begin
        deviceElement:=XMLDokument.createElement('Device');
        deviceListElement.appendChild(deviceElement);

        with project.MidiDevices[gerateZaehler] do
        begin
          currentElement:=XMLDokument.createElement('Name');
          currentElement.text:=Name;
          deviceElement.appendChild(currentElement);

          currentElement:=XMLDokument.createElement('SysEx');
          currentElement.text:=SysEx;
          deviceElement.appendChild(currentElement);
        end;

        // events vorhanden?
        if project.MidiDevices[gerateZaehler].EventList.Count>0 then
        begin
          midiEventListElement:=XMLDokument.createElement('Events');
          deviceElement.appendChild(midiEventListElement);

          // nun von jedem gerät die Events
          for eventZaehler:=0 to project.MidiDevices[gerateZaehler].EventList.Count - 1 do
          begin
            eventElement:=XMLDokument.createElement('Event');
            midiEventListElement.appendChild(eventElement);

            with project.MidiDevices[gerateZaehler].EventList[eventZaehler] do
            begin
              currentElement:=XMLDokument.createElement('Channel');
              currentElement.text:=inttostr(Channel);
              eventElement.appendChild(currentElement);

              currentElement:=XMLDokument.createElement('Typ');
              currentElement.text:=inttostr(ord(Typ));
              eventElement.appendChild(currentElement);

              currentElement:=XMLDokument.createElement('Key');
              currentElement.text:=inttostr(Key);
              eventElement.appendChild(currentElement);

              currentElement:=XMLDokument.createElement('Dmx');
              currentElement.text:=inttostr(DmxChannel);;
              eventElement.appendChild(currentElement);

              currentElement:=XMLDokument.createElement('AutoNoteOff');
              currentElement.text:=inttostr(ord(AutoNoteOff));
              eventElement.appendChild(currentElement);

              currentElement:=XMLDokument.createElement('TypeHandler');
              currentElement.text:=IntToStr(ord(MidiEventType));
              eventElement.appendChild(currentElement);

              if MidiEventType=metTwoChannel then
              begin
                currentElement:=XMLDokument.createElement('Dmx2');
                currentElement.text:=IntToStr(DmxChannel2);
                eventElement.appendChild(currentElement);
              end;
            end;
          end;
        end;
      end;
    end;
  finally
    currentElement:=nil;
    deviceListElement:=nil;
    deviceElement:=nil;
    midiEventListElement:=nil;
    eventElement:=nil;
    universeElement:=nil;
    universesElement:=nil;
  end;
end;

{ TLoadProject }

constructor TLoadProject.Create(const filename: String);
begin
  fXMLDokument:=CreateComObject(CLASS_DOMDocument30) as IXMLDOMDocument2;
  fXMLDokument.async := False;
  fXMLDokument.resolveExternals := False;

  if not fXMLDokument.load('file://'+filename) then
    raise EPersistenceException.Create('can''t open file');
end;

destructor TLoadProject.Destroy;
begin
  fXMLDokument:=nil;
  inherited;
end;

function TLoadProject.Load(): TMidiArtnetProject;
var
  root: IXMLDOMElement;
  version: cardinal;
begin
  root:=fXMLDokument.selectSingleNode('MidiArtnet') as IXMLDOMElement;
  version:=root.getAttribute('version');

  if current_fileversion<>version then
  begin
    case version of
      // no breaking changes, so 2 can also load 1 with "defaults"
      1, 2, 3: begin
      end;
      else
        raise EPersistenceException.Create( format('Invalid file version is %d should be %d - can''t convert.', [version, current_fileversion]));
    end;
  end;

  result:=TMidiArtnetProject.Create;
  case version of
    1,2,3: LoadProjectVersionBefore4(root, result);
    else
      LoadProject(root, result);
  end;

  LoadDevices(root.selectNodes('MidiDevices/Device'), result.MidiDevices);
end;

class procedure TLoadProject.LoadProject(root: IXMLDOMElement; project: TMidiArtnetProject);
var
  i: integer;
  universeList: IXMLDOMNodeList;
  current: IXMLDOMElement;
begin
  current:=root.selectSingleNode('LocalIp') as IXMLDOMElement;
  if assigned(current) then
    project.LocalIp:=current.text;

  universeList:=root.selectNodes('Universes/Universe');

  for i:=0 to universeList.length-1 do
    LoadUniverse(universeList[i] as IXMLDOMElement, project);
end;

class procedure TLoadProject.LoadUniverse(deviceElement: IXMLDOMElement; project: TMidiArtnetProject);
var
  current: IXMLDOMElement;
  ID: integer;
begin
  id:=-1;

  current:=deviceElement.selectSingleNode('ID') as IXMLDOMElement;
  if assigned(current) then
    ID:=StrToInt(current.text);

  if (not id>0) and (id<maxUniverses) then
    raise EPersistenceException.Create('Required universe ID is not valid/present.');
   
  current:=deviceElement.selectSingleNode('RemoteIp') as IXMLDOMElement;
  if assigned(current) then
    project.ArtNetSetting[id].RemoteIp:=current.text;

  current:=deviceElement.selectSingleNode('Network') as IXMLDOMElement;
  if assigned(current) then
    project.ArtNetSetting[id].Network:=StrToInt(current.text);

  current:=deviceElement.selectSingleNode('Subnet') as IXMLDOMElement;
  if assigned(current) then
    project.ArtNetSetting[id].Subnet:=StrToInt(current.text);

  current:=deviceElement.selectSingleNode('Universe') as IXMLDOMElement;
  if assigned(current) then
    project.ArtNetSetting[id].Universe:=StrToInt(current.text);
end;

class procedure TLoadProject.LoadDevices(deviceList: IXMLDOMNodeList; devices: TMidiDevicesList);
var
  i: integer;
  d: TMidiDevice;
begin
  for i:=0 to deviceList.length-1 do
  begin
    d:=TMidiDevice.Create;
    devices.add(d);
    LoadDevice(deviceList[i] as IXMLDOMElement, d);
  end;
end;

class procedure TLoadProject.LoadDevice(deviceElement: IXMLDOMElement; device: TMidiDevice);
var
  current: IXMLDOMElement;
begin
  current:=deviceElement.selectSingleNode('Name') as IXMLDOMElement;
  if assigned(current) then
    device.Name:=current.text;

  current:=deviceElement.selectSingleNode('SysEx') as IXMLDOMElement;
  if assigned(current) then
    device.SysEx:=current.text;

  LoadEvents(deviceElement.selectNodes('Events/Event'), device.EventList);
end;

class procedure TLoadProject.LoadEvents(eventsListDom: IXMLDOMNodeList; eventListe: TMidiEventListe);
var
  i: integer;
  e: TMidiEvent;
begin
  for i:=0 to eventsListDom.length-1 do
  begin
    e:=TMidiEvent.Create;
    eventListe.add(e);
    LoadEvent(eventsListDom[i] as IXMLDOMElement, e);
  end;
end;

class procedure TLoadProject.LoadEvent(eventElement: IXMLDOMElement; event: TMidiEvent);
var
  current: IXMLDOMElement;
begin
  current:=eventElement.selectSingleNode('Channel') as IXMLDOMElement;
  if assigned(current) then
    event.Channel:=strtoint(current.text);

  current:=eventElement.selectSingleNode('Typ') as IXMLDOMElement;
  if assigned(current) then
    event.Typ:=TMidiEventType(strtoint(current.text));

  current:=eventElement.selectSingleNode('Key') as IXMLDOMElement;
  if assigned(current) then
    event.Key:=strtoint(current.text);

  current:=eventElement.selectSingleNode('Dmx') as IXMLDOMElement;
  if assigned(current) then
    event.DmxChannel:=strtoint(current.text);

  current:=eventElement.selectSingleNode('AutoNoteOff') as IXMLDOMElement;
  if assigned(current) then
    event.AutoNoteOff:=boolean(strtoint(current.text));

  current:=eventElement.selectSingleNode('TypeHandler') as IXMLDOMElement;
  if assigned(current) then
    event.MidiEventType:=TMidiEventTypes(strtoint(current.text));

  if event.MidiEventType=metTwoChannel then
  begin
    current:=eventElement.selectSingleNode('Dmx2') as IXMLDOMElement;
    if assigned(current) then
      event.DmxChannel2:=strtoint(current.text);
  end;
end;

class procedure TLoadProject.LoadProjectVersionBefore4(root: IXMLDOMElement; project: TMidiArtnetProject);
var
  current: IXMLDOMElement;
begin
  current:=root.selectSingleNode('LocalIp') as IXMLDOMElement;
  if assigned(current) then
    project.LocalIp:=current.text;

  current:=root.selectSingleNode('RemoteIp') as IXMLDOMElement;
  if assigned(current) then
    project.ArtNetSetting[1].RemoteIp:=current.text;

  current:=root.selectSingleNode('NetSwitch') as IXMLDOMElement;
  if assigned(current) then
    project.ArtNetSetting[1].Network:=StrToInt(current.text);

  current:=root.selectSingleNode('SubSwitch') as IXMLDOMElement;
  if assigned(current) then
    project.ArtNetSetting[1].Subnet:=StrToInt(current.text);


  current:=root.selectSingleNode('Universe') as IXMLDOMElement;
  if assigned(current) then
    project.ArtNetSetting[1].Universe:=StrToInt(current.text);
end;

function TLoadProject.Xml: String;
begin
  result:=fXMLDokument.xml;
end;

constructor TSaveProject.Create(const project: TMidiArtnetProject);
begin
  fXMLDokument:=CreateComObject(CLASS_DOMDocument30) as IXMLDOMDocument2;
  InternalSave(fXMLDokument, project);
end;

function TSaveProject.Save(): String;
begin
  result:=fXMLDokument.xml;
end;

end.
