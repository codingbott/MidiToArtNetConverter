unit artnet_headers;

interface

//////////////////////////////////////////////////////////////
//
//	Copyright Alderamin Group Ltd 1999-2010
//	Author:	Wayne Howell
//	Email:	Support@ArtisticLicence.com
//      Please use discussion forum for tech support.
//       www.ArtisticLicence.com
//
//	This file contains all key defines and structures
//	 for Art-Net
//
//      Updated 21/7/01 WDH
//       New Oem codes added
//	Updated 16/8/01 WDH
//	 Firmware upload added
//	Updated 18/2/02 WDH
//	 Art-Net V1.4n updates added
//      Updated 22/5/02 to allocate ADB OEM block
//      Updated 2/8/02 to allocate Ether-Lynx OEM block
//      Updated 12/8/02 to allocate Maxxyz DMX Box
//	Updated 29/8/02 to allocate Enttec an OEM block
//	Updated 13/9/02 for V1.4M document including:
//		ArtPollServerReply
//		IP programming
//		RDM
//	Updated 26/3/03 to add IES OEM codes
//	updated 20/5/03 to add EDI code
//	updated 19/12/03 to add Goldstage code & RDM versions
//	         AL products
//	updated 12/3/04 to add LSC codes
//	updated 17/6/04 Added Invisible Rival
//	updated 14/10/04 Added Bigfoot
//      updated 12/12/04 Added packet counter defines
//	updated 10/01/07 Added RDM Standard V1.0 support
//	updated 11/11/07 Added more oem codes
//	updated 20/11/07 Added more oem codes
//	updated 20/11/09 Added Diagnostics and command packets
//	updated 2/9/10 Added Art-Net Time Code packets
//
//
//////////////////////////////////////////////////////////////
const
  artnetheader: array[1..8] of ansichar = 'Art-Net'#0;

{
#ifndef _ARTNET_H_
#define _ARTNET_H_
}

{
#include "RDM.h"
#include "Art-NetOemCodes.h"
}

{
#define uchar unsigned char
#define ushort unsigned short int
#define ulong unsigned int
// 8, 16, 32 bit fields
}
type
  uchar = byte;
  ushort = word;
  ulong = cardinal;

{
#define NETID0 2
	// NetID when DIP Sw #4 =OFF DEFAULT
#define NETID1 10
	// NetID when DIP Sw #4 =ON
}
const
  NETID0 = 2;
  NETID1 = 10;
{
#define DefaultPort 0x1936
}
const
  DefaultPort:ushort = $1936;

{
#define ProtocolVersion 14
	// DMX-Hub protocol version.
}
const
  ProtocolVersion:ushort = Swap(14);

// OpCodes (byte-swapped)
{
#define OpPoll   	        0x2000 // Poll
#define OpPollReply   	  	0x2100 // ArtPollReply
#define OpPollFpReply    	0x2200 // Additional advanced reply
#define OpDiagData	    	0x2300 // Diagnostics data message
#define OpCommand	    	0x2400 // Send command / property strings.

#define OpPoll   	        0x2000 // Poll
#define OpPollReply   	  	0x2100 // ArtPollReply
#define OpPollFpReply    	0x2200 // Additional advanced reply
#define OpDiagData	    	0x2300 // Diagnostics data message
#define OpCommand	    	0x2400 // Send command / property strings.

#define OpOutput 	       	0x5000 // Output
#define OpAddress 	  	0x6000 // Program Node Settings
#define OpInput 	        0x7000 // Setup DMX input enables

#define OpTodRequest        	0x8000 // Requests RDM Discovery ToD
#define OpTodData        	0x8100 // Send RDM Discovery ToD
#define OpTodControl        	0x8200 // Control RDM Discovery
#define OpRdm	        	0x8300 // Non-Discovery RDM Message
#define OpRdmSub                0x8400 // Compressed subdevice data

#define OpMedia	        	0x9000 // Streaming data from media server
#define OpMediaPatch        	0x9100 // Coord setup to media server
#define OpMediaControl        	0x9200 // Control media server
#define OpMediaControlReply    	0x9300 // Reply from media server

#define OpTimeCode          	0x9700 // Transports Time Code
#define OpTimeSync          	0x9800 // Time & Date synchronise nodes
#define OpTrigger          	0x9900 // Trigger and macro
#define OpDirectory          	0x9a00 // Request node file directory
#define OpDirectoryReply       	0x9b00 // Send file directory macro

#define OpVideoSetup 	      0xa010 // Setup video scan and font
#define OpVideoPalette 	      0xa020 // Setup colour palette
#define OpVideoData 	      0xa040 // Video Data

#define OpMacMaster 	      0xf000
#define OpMacSlave 	      0xf100
#define OpFirmwareMaster      0xf200 // For sending firmware updates
#define OpFirmwareReply       0xf300 // Node reply during firmware update
#define OpFileTnMaster        0xf400 // Upload user file to node
#define OpFileFnMaster        0xf500 // Download user file from node
#define OpFileFnReply         0xf600 // Ack file packet received from node

#define OpIpProg	      0xf800 // For sending IP programming info.
#define OpIpProgReply	      0xf900 // Node reply during IP programming.
}
const
  OpPoll:ushort = $2000; // Poll
  OpPollReply:ushort = $2100; // ArtPollReply
  OpPollFpReply:ushort = $2200; // Additional advanced reply
  OpDiagData:ushort = $2300; // Diagnostics data message
  OpCommand:ushort = $2400; // Send command / property strings.

  OpOutput:ushort = $5000; // Output
  OpAddress:ushort = $6000; // Program Node Settings
  OpInput:ushort = $7000; // Setup DMX input enables

  OpTodRequest:ushort = $8000; // Requests RDM Discovery ToD
  OpTodData:ushort = $8100; // Send RDM Discovery ToD
  OpTodControl:ushort = $8200; // Control RDM Discovery
  OpRdm:ushort = $8300; // Non-Discovery RDM Message
  OpRdmSub:ushort = $8400; // Compressed subdevice data

  OpMedia:ushort = $9000; // Streaming data from media server
  OpMediaPatch:ushort = $9100; // Coord setup to media server
  OpMediaControl:ushort = $9200; // Control media server
  OpMediaControlReply:ushort = $9300; // Reply from media server

  OpTimeCode:ushort = $9700; // Transports Time Code
  OpTimeSync:ushort = $9800; // Time & Date synchronise nodes
  OpTrigger:ushort = $9900; // Trigger and macro
  OpDirectory:ushort = $9a00; // Request node file directory
  OpDirectoryReply:ushort = $9b00; // Send file directory macro

  OpVideoSetup:ushort = $a010; // Setup video scan and font
  OpVideoPalette:ushort = $a020; // Setup colour palette
  OpVideoData:ushort = $a040; // Video Data

  OpMacMaster:ushort = $f000;
  OpMacSlave:ushort = $f100;
  OpFirmwareMaster:ushort = $f200; // For sending firmware updates
  OpFirmwareReply:ushort = $f300; // Node reply during firmware update
  OpFileTnMaster:ushort = $f400; // Upload user file to node
  OpFileFnMaster:ushort = $f500; // Download user file from node
  OpFileFnReply:ushort = $f600; // Ack file packet received from node

  OpIpProg:ushort = $f800; // For sending IP programming info.
  OpIpProgReply:ushort = $f900; // Node reply during IP programming.


/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// Style codes for ArtPollReply
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
{
#define StyleNode	0	// Responder is a Node (DMX <-> Ethernet Device)
#define StyleServer	1	// Lighting console or similar
#define StyleMedia	2	// Media Server such as Video-Map, Hippotizer, RadLight, Catalyst, Pandora's Box
#define StyleRoute	3	// Data Routing device
#define StyleBackup	4	// Data backup / real time player such as Four-Play
#define StyleConfig	5	// Configuration tool such as DMX-Workshop
#define StyleVisual     6       // Visualiser
}

const
  StyleNode =	0;	// Responder is a Node (DMX <-> Ethernet Device)
  StyleServer	= 1;	// Lighting console or similar
  StyleMedia = 2;	// Media Server such as Video-Map, Hippotizer, RadLight, Catalyst, Pandora's Box
  StyleRoute = 3;	// Data Routing device
  StyleBackup	= 4;	// Data backup / real time player such as Four-Play
  StyleConfig =	5;	// Configuration tool such as DMX-Workshop
  StyleVisual = 6;       // Visualiser

/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// Video Specific Defines
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
{
#define MaxWinFontChar  	64      // Max char in windows font name
#define MaxFontChar     	256     // Max char in a soft font
#define MaxFontHeight   	16      // Max scan lines per char
#define MaxColourPalette        17      // Max colour entry in palette
#define MaxVideoX       	80      // Max Char across screen
#define MaxVideoY       	50      // Max Lines down screen
#define MaxUserFiles       	400     // Max user files in a node
}
const
  MaxWinFontChar = 64;      // Max char in windows font name
  MaxFontChar =	256;     // Max char in a soft font
  MaxFontHeight = 16;      // Max scan lines per char
  MaxColourPalette = 17;      // Max colour entry in palette
  MaxVideoX = 80;      // Max Char across screen
  MaxVideoY =  50;      // Max Lines down screen
  MaxUserFiles = 400;     // Max user files in a node

/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// Report Codes (Status reports)
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
{
#define RcDebug		0x0000	// Booted in debug mode (Only used in development
#define RcPowerOk	0x0001	// Power On Tests successful
#define RcPowerFail	0x0002	// Hardware tests failed at Power On
#define RcSocketWr1	0x0003	// Last UDP from Node failed due to truncated length,
						//  Most likely caused by a collision.
#define RcParseFail	0x0004	// Unable to identify last UDP transmission.
						// Check OpCode and packet length
#define RcUdpFail	0x0005	// Unable to open Udp Socket in last transmission attempt
#define RcShNameOk	0x0006	// Confirms that Short Name programming via ArtAddress accepted
#define RcLoNameOk	0x0007	// Confirms that Long Name programming via ArtAddress accepted
#define RcDmxError	0x0008	// DMX512 receive errors detected
#define RcDmxUdpFull	0x0009	// Ran out of internal DMX transmit buffers
				//  Most likely caused by receiving ArtDmx
				//  packets at a rate faster than DMX512 transmit
				//  speed
#define RcDmxRxFull	0x000a	// Ran out of internal DMX rx buffers
#define RcSwitchErr	0x000b	// Rx Universe switches conflict
#define RcConfigErr	0x000c	// Node's hardware configuration is wrong
#define RcDmxShort	0x000d	// DMX output is shorted
#define RcFirmFail	0x000e	// Last firmware upload failed.
#define RcUserFail	0x000f	// User attempted to change physical switches when universe switches locked
}

const
  RcDebug : ushort = $0000; // Booted in debug mode (Only used in development
  RcPowerOk : ushort = $0001; // Power On Tests successful
  RcPowerFail : ushort = $0002; // Hardware tests failed at Power On
  RcSocketWr1 : ushort = $0003; // Last UDP from Node failed due to truncated length,
						//  Most likely caused by a collision.
  RcParseFail : ushort = $0004; // Unable to identify last UDP transmission.
						// Check OpCode and packet length
  RcUdpFail : ushort = $0005; // Unable to open Udp Socket in last transmission attempt
  RcShNameOk : ushort = $0006; // Confirms that Short Name programming via ArtAddress accepted
  RcLoNameOk : ushort = $0007; // Confirms that Long Name programming via ArtAddress accepted
  RcDmxError : ushort = $0008; // DMX512 receive errors detected
  RcDmxUdpFull : ushort = $0009; // Ran out of internal DMX transmit buffers
				//  Most likely caused by receiving ArtDmx
				//  packets at a rate faster than DMX512 transmit
				//  speed
  RcDmxRxFull : ushort = $000a; // Ran out of internal DMX rx buffers
  RcSwitchErr : ushort = $000b; // Rx Universe switches conflict
  RcConfigErr : ushort = $000c; // Node's hardware configuration is wrong
  RcDmxShort : ushort = $000d; // DMX output is shorted
  RcFirmFail : ushort = $000e; // Last firmware upload failed.
  RcUserFail : ushort = $000f; // User attempted to change physical switches when universe switches locked

// Defines for ArtAddress Command field
{
#define AcNone          0       // No Action
#define AcCancelMerge   1       // The next ArtDmx packet cancels Node's merge mode
#define AcLedNormal     2       // Node front panel indicators operate normally
#define AcLedMute       3       // Node front panel indicators are muted
#define AcLedLocate     4       // Fast flash all indicators for locate
#define AcResetRxFlags  5       // Reset the receive DMX flags for errors, SI's, Text & Test packets

#define AcMergeLtp0	0x10		// Set Port 0 to merge in LTP.
#define AcMergeLtp1	0x11		// Set Port 1 to merge in LTP.
#define AcMergeLtp2	0x12		// Set Port 2 to merge in LTP.
#define AcMergeLtp3	0x13		// Set Port 3 to merge in LTP.

#define AcMergeHtp0	0x50		// Set Port 0 to merge in HTP. (Default Mode)
#define AcMergeHtp1	0x51		// Set Port 1 to merge in HTP.
#define AcMergeHtp2	0x52		// Set Port 2 to merge in HTP.
#define AcMergeHtp3	0x53		// Set Port 3 to merge in HTP.

#define AcClearOp0	0x90		// Clear all data buffers associated with output port 0
#define AcClearOp1	0x91		// Clear all data buffers associated with output port 1
#define AcClearOp2	0x92		// Clear all data buffers associated with output port 2
#define AcClearOp3	0x93		// Clear all data buffers associated with output port 3
}
const
  AcNone = 0;       // No Action
  AcCancelMerge = 1;       // The next ArtDmx packet cancels Node's merge mode
  AcLedNormal = 2;       // Node front panel indicators operate normally;
  AcLedMute = 3;       // Node front panel indicators are muted
  AcLedLocate = 4;       // Fast flash all indicators for locate
  AcResetRxFlags = 5;       // Reset the receive DMX flags for errors, SI's, Text & Test packets

  AcMergeLtp0 = $10; // Set Port 0 to merge in LTP.
  AcMergeLtp1 = $11; // Set Port 1 to merge in LTP.
  AcMergeLtp2 = $12; // Set Port 2 to merge in LTP.
  AcMergeLtp3 = $13; // Set Port 3 to merge in LTP.

  AcMergeHtp0 = $50; // Set Port 0 to merge in HTP. (Default Mode)
  AcMergeHtp1 = $51; // Set Port 1 to merge in HTP.
  AcMergeHtp2 = $52; // Set Port 2 to merge in HTP.
  AcMergeHtp3 = $53; // Set Port 3 to merge in HTP.

  AcClearOp0 = $90; // Clear all data buffers associated with output port 0
  AcClearOp1 = $91; // Clear all data buffers associated with output port 1
  AcClearOp2 = $92; // Clear all data buffers associated with output port 2
  AcClearOp3 = $93; // Clear all data buffers associated with output port 3

/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// Indices to Packet Count Array
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
{
#define PkOpPoll                0       // Poll #
#define PkOpPollReply           1       // ArtPollReply #
#define PkOpPollFpReply         2       // Reply from Four-Play (Advanced Reply) #
#define PkOpOutput              3       // DMX Stream #
#define PkOpAddress             4       // Program Node Settings #
#define PkOpInput               5       // Setup DMX input enables #
#define PkOpTodRequest          6       // Requests RDM Discovery ToD #
#define PkOpTodData             7       // Send RDM Discovery ToD #
#define PkOpTodControl          8       // Control RDM Discovery #
#define PkOpMedia               9       // Streaming data from media server #
#define PkOpMediaPatch          10      // Coord setup to media server #
#define PkOpMediaControl        11      // Control media server #
#define PkOpMediaControlReply   12      // Reply from media server #
#define PkOpTimeSync            13      // Time & Date synchronise nodes #
#define PkOpTrigger             14      // Trigger and macro #
#define PkOpDirectory           15      // Request node file directory #
#define PkOpDirectoryReply      16      // Send file directory list #
#define PkOpVideoSetup          17 	    // Setup video scan and font #
#define PkOpVideoPalette        18 	    // Setup colour palette #
#define PkOpVideoData           19      // Video Data #
#define PkOpFirmwareMaster      20      // For sending firmware updates #
#define PkOpFirmwareReply       21      // Node reply during firmware update #
#define PkOpFileTnMaster        22      // Upload user file to node #
#define PkOpFileFnMaster        23      // Download user file from node  #
#define PkOpFileFnReply         24      // Ack file packet received from node  #
#define PkOpIpProg              25      // For sending IP programming info. #
#define PkOpIpProgReply         26      // Node reply during IP programming. #

#define PkOpRdm                 27      // Non-Discovery RDM Message
#define PkOpRdmSub              28      // Compressed rdm
#define PkOpRdmStd      	29	// ArtRdm - contains RDM Std
#define PkOpRdmDraft      	30	// ArtRdm - contains RDM draft

#define PkErrorStart            31      // DEFINES ABOVE ARE PACKETS, BELOW ARE ERRORS & WARNINGS
#define PkOpRdmBadDec      	32	// ArtRdm - failed to decode draft vs std
#define PkPacketNotUdp          33      // Warning Non UDP packet
#define PkPacketNotArtNet       34      // Warning Udp packet is not Art-Net
#define PkPacketNotIpV4         35      // Warning Non IP V4 packet received

#define PkPacketLimBroad        36      // Warning Limited broadcast Art-Net detected -------------
#define PkPacketNetIdMismatch   37      // Warning Art-Net on different NetId detected -------------
#define PkPacketUnicastArtDmx   38      // Warning Unicast ArtDmx packets detected -------------

#define PkPacketTooLong         39      // Error Udp packet was too long
#define PkPacketUnknownOpCode   40      // Error Undefined packet opcode #
#define PkPacketBadSourceUdp    41      // Error Udp source port wrong
#define PkPacketBadDestUdp      42      // Error Udp dest port wrong
#define PkPacketBadChecksumUdp  43      // Error Udp checksum is zero

#define PkMax                   44      //
}
const
  PkOpPoll = 0 ; // Poll #
  PkOpPollReply = 1 ; // ArtPollReply #
  PkOpPollFpReply = 2 ; // Reply from Four-Play (Advanced Reply) #
  PkOpOutput = 3 ; // DMX Stream #
  PkOpAddress = 4 ; // Program Node Settings #
  PkOpInput = 5 ; // Setup DMX input enables #
  PkOpTodRequest = 6 ; // Requests RDM Discovery ToD #
  PkOpTodData = 7 ; // Send RDM Discovery ToD #
  PkOpTodControl = 8 ; // Control RDM Discovery #
  PkOpMedia = 9 ; // Streaming data from media server #
  PkOpMediaPatch = 10; // Coord setup to media server #
  PkOpMediaControl = 11; // Control media server #
  PkOpMediaControlReply= 12; // Reply from media server #
  PkOpTimeSync = 13; // Time & Date synchronise nodes #
  PkOpTrigger = 14; // Trigger and macro #
  PkOpDirectory = 15; // Request node file directory #
  PkOpDirectoryReply = 16; // Send file directory list #
  PkOpVideoSetup = 17 ; // Setup video scan and font #
  PkOpVideoPalette = 18 ; // Setup colour palette #
  PkOpVideoData = 19; // Video Data #
  PkOpFirmwareMaster = 20; // For sending firmware updates #
  PkOpFirmwareReply = 21; // Node reply during firmware update #
  PkOpFileTnMaster = 22; // Upload user file to node #
  PkOpFileFnMaster = 23; // Download user file from node#
  PkOpFileFnReply= 24; // Ack file packet received from node#
  PkOpIpProg = 25; // For sending IP programming info. #
  PkOpIpProgReply= 26; // Node reply during IP programming. #

  PkOpRdm = 27; // Non-Discovery RDM Message
  PkOpRdmSub = 28; // Compressed rdm
  PkOpRdmStd = 29; // ArtRdm - contains RDM Std
  PkOpRdmDraft = 30; // ArtRdm - contains RDM draft

  PkErrorStart = 31; // DEFINES ABOVE ARE PACKETS, BELOW ARE ERRORS & WARNINGS
  PkOpRdmBadDec = 32; // ArtRdm - failed to decode draft vs std
  PkPacketNotUdp = 33; // Warning Non UDP packet
  PkPacketNotArtNet = 34; // Warning Udp packet is not Art-Net
  PkPacketNotIpV4 = 35; // Warning Non IP V4 packet received

  PkPacketLimBroad = 36; // Warning Limited broadcast Art-Net detected -------------
  PkPacketNetIdMismatch = 37; // Warning Art-Net on different NetId detected -------------
  PkPacketUnicastArtDmx = 38; // Warning Unicast ArtDmx packets detected -------------

  PkPacketTooLong = 39; // Error Udp packet was too long
  PkPacketUnknownOpCode = 40; // Error Undefined packet opcode #
  PkPacketBadSourceUdp = 41; // Error Udp source port wrong
  PkPacketBadDestUdp = 42; // Error Udp dest port wrong
  PkPacketBadChecksumUdp = 43; // Error Udp checksum is zero

  PkMax = 44; //

/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// Data array lengths
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
{
#define MaxNumPorts 4
#define MaxExNumPorts 32
#define ShortNameLength 18
#define LongNameLength 64
#define PortNameLength 32
#define MaxDataLength 512
}
const
  MaxNumPorts = 4;
  MaxExNumPorts = 32;
  ShortNameLength = 18;
  LongNameLength = 64;
  PortNameLength = 32;
  MaxDataLength = 512;

/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// Diagnostics priority Codes
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
{
#define	DpLow		0x10
#define	DpMed 		0x40
#define	DpHigh 		0x80
#define	DpCritical 	0xe0
#define	DpVol 		0xf0		//volatile messages are displayed on a caption line in DMX-Workshop, all others are listed in order
#define DpNone		0xff
}

const
	DpLow	 =	$10;
	DpMed  =		$40;
	DpHigh =		$80;
	DpCritical =	$e0;
	DpVol 	=	$f0;		//volatile messages are displayed on a caption line in DMX-Workshop, all others are listed in order
  DpNone	=	$ff;

/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// Tod Command defines for RDM discovery.
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
{
#define TodFull		0	// Full Discovery.
#define TodNak		0xff	// ToD not available.
}
const
  TodFull	= 0;	// Full Discovery.
  TodNak	 =	$ff;	// ToD not available.

/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// RDM discovery control commands.
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
{
#define AtcNone		0	// No Action.
#define AtcFlush	1	// Force full discovery.
}
const
  AtcNone = 0;	// No Action.
  AtcFlush = 1;	// Force full discovery.



/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// RDM Message Processing commands.
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
{
#define ArProcess		0	// Process Message.
}
const
  ArProcess	= 0;	// Process Message.

/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// Sub-Structure for IP and Port
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
(*
typedef struct {
	uchar IP[4];	// IP address
	ushort Port;	// UDP port	BYTE-SWAPPED MANUALLY
} T_Addr;

*)

type
  T_Addr = packed record
    IP : array[1..4] of uchar;
    Port: ushort;
  end;

/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// Poll request from Server to Node or Server to Server.
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
(*
typedef struct S_ArtPoll {
	uchar ID[8];                    // protocol ID = "Art-Net"
	ushort OpCode;                  // == OpPoll
	uchar VersionH;                 // 0
	uchar Version;                  // protocol version, set to ProtocolVersion
	uchar TalkToMe;                 // bit 0 = not used

                                        // bit 1 = 0 then Node only sends ArtPollReply when polled
                                        // bit 1 = 1 then Node sends ArtPollReply when it needs to

                                        // bit 2 = 0 Do not send me disagnostic messages
                                        // bit 2 = 1 Send me diagnostics messages

                                        // bit 3 = 0 (If Bit 2 then) broadcast diagnostics messages
                                        // bit 3 = 1 (If Bit 2 then) unicast diagnostics messages

	uchar Priority;			// Set the lowest priority of diagnostics message that node should send. See DpXxx defines above.
} T_ArtPoll;
*)

type
  P_ArtBasicPacket = ^T_ArtBasicPacket;
  T_ArtBasicPacket = packed record
    ID: array[1..8] of ansichar; // protocol ID = "Art-Net"
    OpCode: ushort; // == OpPoll
  end;
  
type
  P_ArtPoll = ^T_ArtPoll;
  T_ArtPoll = packed record
    ID: array[1..8] of ansichar; // protocol ID = "Art-Net"
    OpCode: ushort; // == OpPoll
    VersionH, // 0
    Version: uchar; // protocol version, set to ProtocolVersion
    TalkToMe: uchar; // bit 0 = not used
                      // bit 1 = 0 then Node only sends ArtPollReply when polled
                      // bit 1 = 1 then Node sends ArtPollReply when it needs to

                      // bit 2 = 0 Do not send me disagnostic messages
                      // bit 2 = 1 Send me diagnostics messages

                      // bit 3 = 0 (If Bit 2 then) broadcast diagnostics messages
                      // bit 3 = 1 (If Bit 2 then) unicast diagnostics messages
    Priority: uchar;  // Set the lowest priority of diagnostics message that node should send. See DpXxx defines above.
  end;

/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// ArtPollReply is sent in reply to an ArtPoll. It is always broadcast
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
(*
typedef struct S_ArtPollReply {
	uchar ID[8];                    // protocol ID = "Art-Net"
	ushort OpCode;                  // == OpPollReply
	T_Addr BoxAddr;                 // 0 if not yet configured

	uchar VersionInfoH;             // The node's current FIRMWARE VERS hi
	uchar VersionInfo;              // The node's current FIRMWARE VERS lo

	uchar SubSwitchH;               // 0 - not used yet
	uchar SubSwitch;                // from switch on front panel (0-15)
					//

	uchar OemH;
        uchar Oem;				  // Manufacturer code, bit 15 set if
						  // extended features avail

	uchar UbeaVersion;              // Firmware version of UBEA

	uchar Status;                             // bit 0 = 0 UBEA not present
                                                  // bit 0 = 1 UBEA present
						  // bit 1 = 0 Not capable of RDM (Uni-directional DMX)
						  // bit 1 = 1 Capable of RDM (Bi-directional DMX)
						  // bit 2 = 0 Booted from flash (normal boot)
						  // bit 2 = 1 Booted from ROM (possible error condition)
                                                  // bit 3 = Not used
                                                  // bit 54 = 00 Universe programming authority unknown
                                                  // bit 54 = 01 Universe programming authority set by front panel controls
                                                  // bit 54 = 10 Universe programming authority set by network
                                                  // bit 76 = 00 Indicators Normal
                                                  // bit 76 = 01 Indicators Locate
                                                  // bit 76 = 10 Indicators Mute



        ushort EstaMan;			  // Reserved for ESTA manufacturer id lo, zero for now

	uchar ShortName[ShortNameLength]; // short name defaults to IP
	uchar LongName[LongNameLength];   // long name
	uchar NodeReport[LongNameLength]; // Text feedback of Node status or errors
					  //  also used for debug info

	uchar NumPortsH;                // 0
	uchar NumPorts;                 // 4 If num i/p ports is dif to output ports, return biggest

	uchar PortTypes[MaxNumPorts];   // bit 7 is output
                                        // bit 6 is input
					// bits 0-5 are protocol number (0= DMX, 1=MIDI)
                                        // for DMX-Hub ={0xc0,0xc0,0xc0,0xc0};


        uchar GoodInput[MaxNumPorts];  	// bit 7 is data received
                                        // bit 6 is data includes test packets
                                        // bit 5 is data includes SIP's
					// bit 4 is data includes text
					// bit 3 set is input is disabled
                                        // bit 2 is receive errors
					// bit 1-0 not used, transmitted as zero.
					// Don't test for zero!

	uchar GoodOutput[MaxNumPorts]; 	// bit 7 is data is transmitting
					// bit 6 is data includes test packets
					// bit 5 is data includes SIP's
					// bit 4 is data includes text
					// bit 3 output is merging data.
					// bit 2 set if DMX output short detected on power up
					// bit 1 set if DMX output merge mode is LTP
					// bit 0 not used, transmitted as zero.

        uchar Swin[MaxNumPorts];   	// Low nibble is the port input address wheel for this port.
                                        // Hi Nibble is the Sub-net
					// This byte shows to which of 256 universes, the
					// data belongs
                                        // THIS IS FOR INPUT - ART-NET or DMX
                                        // NB ON ART-NET II THESE 4 UNIVERSES WILL BE UNICAST TO.


	uchar Swout[MaxNumPorts];   	// Low nibble is the port output address wheel for this port.
        				// Hi Nibble is the Sub-net
					// This byte shows to which of 256 universes, the
					// data belongs
                                        // THIS IS FOR OUTPUT - ART-NET or DMX.
                                        // NB ON ART-NET II THESE 4 UNIVERSES WILL BE UNICAST TO.

	uchar SwVideo;		   	// Low nibble is the value of the video
					// output channel

	uchar SwMacro;		   	// Bit 0 is Macro input 1
					// Bit 7 is Macro input 8
					// Only implemented if OEM bit 15 set.
					// Netgate XT contains this implementation
					// Any change in state of a bit will
					//  cause a transmission.
					// Server should not assume that only
					//  one bit has changed.
					// The Node is responsible for debounce

        uchar SwRemote;		   	// Bit 0 is Remote input 1
					// Bit 7 is Remote input 8
					// Only implemented if OEM bit 15 set.
					// Netgate XT contains this implementation
					// Any change in state of a bit will
					//  cause a transmission.
					// Server should not assume that only
					//  one bit has changed.
					// The Node is responsible for debounce

	uchar Spare1;              	// Spare, currently zero
	uchar Spare2;              	// Spare, currently zero
	uchar Spare3;              	// Spare, currently zero
	uchar Style;              	// Set to Style code to describe type of equipment

	uchar Mac[6];   	        // Mac Address, zero if info not available

	uchar 	BindIp[4];		// If this unit is part of a larger or modular product, this is the IP of the root device.
	uchar	BindIndex;		// Set to zero if no binding, otherwise this number represents the order of bound devices. A lower number means closer to root device.

	uchar 	Status2;                          // bit 0 = 0 Node does not support web browser
        					  // bit 0 = 1 Node supports web browser configuration

        					  // bit 1 = 0 Node's IP address is manually configured
        					  // bit 1 = 1 Node's IP address is DHCP configured

        					  // bit 2 = 0 Node is not DHCP capable
                                                  // bit 2 = 1 Node is DHCP capable

                                                  // bit 2-7 not implemented, transmit as zero



        uchar Filler[26];               // Filler bytes, currently zero.

} T_ArtPollReply;
*)
type
  P_ArtPollReply = ^T_ArtPollReply;
  T_ArtPollReply = packed record
	  ID: array[1..8] of ansichar;                    // protocol ID = "Art-Net"
	  OpCode: ushort;                  // == OpPollReply
	  BoxAddr: T_Addr;                 // 0 if not yet configured

    VersionInfoH: uchar;
    VersionInfoL: uchar;

	  NetSwitch: uchar;
	  SubSwitch: uchar;                // from switch on front panel (0-15)
					//

	  OemH: uchar;
    Oem: uchar;				  // Manufacturer code, bit 15 set if
						  // extended features avail

	  UbeaVersion: uchar;              // Firmware version of UBEA

	  Status: uchar;                             // bit 0 = 0 UBEA not present
                                                  // bit 0 = 1 UBEA present
						  // bit 1 = 0 Not capable of RDM (Uni-directional DMX)
						  // bit 1 = 1 Capable of RDM (Bi-directional DMX)
						  // bit 2 = 0 Booted from flash (normal boot)
						  // bit 2 = 1 Booted from ROM (possible error condition)
                                                  // bit 3 = Not used
                                                  // bit 54 = 00 Universe programming authority unknown
                                                  // bit 54 = 01 Universe programming authority set by front panel controls
                                                  // bit 54 = 10 Universe programming authority set by network
                                                  // bit 76 = 00 Indicators Normal
                                                  // bit 76 = 01 Indicators Locate
                                                  // bit 76 = 10 Indicators Mute



    EstaMan: ushort;			  // Reserved for ESTA manufacturer id lo, zero for now

	  ShortName: array[1..ShortNameLength] of ansichar; // short name defaults to IP
	  LongName: array[1..LongNameLength] of ansichar;   // long name
	  NodeReport: array[1..LongNameLength] of ansichar; // Text feedback of Node status or errors
					  //  also used for debug info

	  NumPortsH: uchar;                // 0
	  NumPorts: uchar;                 // 4 If num i/p ports is dif to output ports, return biggest

	  PortTypes: array[1..MaxNumPorts] of uchar;   // bit 7 is output
                                        // bit 6 is input
					// bits 0-5 are protocol number (0= DMX, 1=MIDI)
                                        // for DMX-Hub ={0xc0,0xc0,0xc0,0xc0};


    GoodInput: array[1..MaxNumPorts] of uchar;  	// bit 7 is data received
                                        // bit 6 is data includes test packets
                                        // bit 5 is data includes SIP's
					// bit 4 is data includes text
					// bit 3 set is input is disabled
                                        // bit 2 is receive errors
					// bit 1-0 not used, transmitted as zero.
					// Don't test for zero!

	  GoodOutput: array[1..MaxNumPorts] of uchar; 	// bit 7 is data is transmitting
					// bit 6 is data includes test packets
					// bit 5 is data includes SIP's
					// bit 4 is data includes text
					// bit 3 output is merging data.
					// bit 2 set if DMX output short detected on power up
					// bit 1 set if DMX output merge mode is LTP
					// bit 0 not used, transmitted as zero.

    Swin: array[1..MaxNumPorts] of uchar;   	// Low nibble is the port input address wheel for this port.
                                        // Hi Nibble is the Sub-net
					// This byte shows to which of 256 universes, the
					// data belongs
                                        // THIS IS FOR INPUT - ART-NET or DMX
                                        // NB ON ART-NET II THESE 4 UNIVERSES WILL BE UNICAST TO.


	  Swout: array[1..MaxNumPorts] of uchar;   	// Low nibble is the port output address wheel for this port.
        				// Hi Nibble is the Sub-net
					// This byte shows to which of 256 universes, the
					// data belongs
                                        // THIS IS FOR OUTPUT - ART-NET or DMX.
                                        // NB ON ART-NET II THESE 4 UNIVERSES WILL BE UNICAST TO.

	  SwVideo: uchar;		   	// Low nibble is the value of the video
					// output channel

	  SwMacro: uchar;		   	// Bit 0 is Macro input 1
					// Bit 7 is Macro input 8
					// Only implemented if OEM bit 15 set.
					// Netgate XT contains this implementation
					// Any change in state of a bit will
					//  cause a transmission.
					// Server should not assume that only
					//  one bit has changed.
					// The Node is responsible for debounce

    SwRemote: uchar;		   	// Bit 0 is Remote input 1
					// Bit 7 is Remote input 8
					// Only implemented if OEM bit 15 set.
					// Netgate XT contains this implementation
					// Any change in state of a bit will
					//  cause a transmission.
					// Server should not assume that only
					//  one bit has changed.
					// The Node is responsible for debounce

	  Spare1: uchar;              	// Spare, currently zero
	  Spare2: uchar;              	// Spare, currently zero
	  Spare3: uchar;              	// Spare, currently zero
	  Style: uchar;              	// Set to Style code to describe type of equipment

	  Mac: array[1..6] of uchar;   	        // Mac Address, zero if info not available

	  BindIp: array[1..4] of uchar;		// If this unit is part of a larger or modular product, this is the IP of the root device.
	  BindIndex: uchar;		// Set to zero if no binding, otherwise this number represents the order of bound devices. A lower number means closer to root device.

	  Status2: uchar;                          // bit 0 = 0 Node does not support web browser
        					  // bit 0 = 1 Node supports web browser configuration

        					  // bit 1 = 0 Node's IP address is manually configured
        					  // bit 1 = 1 Node's IP address is DHCP configured

        					  // bit 2 = 0 Node is not DHCP capable
                                                  // bit 2 = 1 Node is DHCP capable

                                                  // bit 2-7 not implemented, transmit as zero



    Filler: array[1..26] of uchar;               // Filler bytes, currently zero.
  end;


/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// The following packet is used to transfer DMX to and from the Node
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
(*
typedef struct S_ArtDmx {
	uchar ID[8];                    // protocol ID = "Art-Net"
	ushort OpCode;                  // == OpOutput
	uchar VersionH;                 // 0
	uchar Version;                  // protocol version, set to ProtocolVersion
	uchar Sequence;			// 0 if not used, else 1-255 incrementing sequence number
	uchar Physical;                 // The physical i/p 0-3. For Debug only
	ushort Universe;                // hi nib = subnet, lo nib = wheel position
	ushort Length;			// BYTE-SWAPPED MANUALLY. Length of array below
	uchar Data[MaxDataLength];
} T_ArtDmx;
*)
type
  T_ArtDmx = packed record
	  ID: array[1..8] of ansichar;                    // protocol ID = "Art-Net"
	  OpCode: ushort;                  // == OpOutput
	  Version: ushort;                  // protocol version, set to ProtocolVersion
	  Sequence: uchar;			// 0 if not used, else 1-255 incrementing sequence number
	  Physical: uchar;                 // The physical i/p 0-3. For Debug only
	  SubUni: uchar;
    Net: uchar;
	  Length: ushort;			// BYTE-SWAPPED MANUALLY. Length of array below
	  Data: array[1..MaxDataLength] of uchar;
  end;

/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// The following packet is used to transfer diagnostic data from node to server
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
(*
typedef struct S_ArtDiagData {
	uchar ID[8];                    // protocol ID = "Art-Net"
	ushort OpCode;                  // == OpDiagData
	uchar VersionH;                 // 0
	uchar Version;                  // protocol version, set to ProtocolVersion
	uchar Filler1;
	uchar Priority;                 // The message priority, see DpXxxx defines above.
	ushort Index;                	// 16 bit unsigned number indicating the temporal sequence of messages
	ushort Length;			// BYTE-SWAPPED MANUALLY. Length of array below
	uchar Data[MaxDataLength];
} T_ArtDiagData;
*)
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// The following packet is used to transfer diagnostic data from node to server
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
(*
typedef struct S_ArtCommand {
	uchar ID[8];                    // protocol ID = "Art-Net"
	ushort OpCode;                  // == OpCommand
	uchar VersionH;                 // 0
	uchar Version;                  // protocol version, set to ProtocolVersion
	uchar Filler1;
	uchar Filler2;
	ushort Length;			// BYTE-SWAPPED MANUALLY. Length of array below
	uchar Data[MaxDataLength];
} T_ArtCommand;
*)

/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// The following packet is used to transfer settings from server to node
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
(*
typedef struct S_ArtAddress {
	uchar ID[8];                    // protocol ID = "Art-Net"
	ushort OpCode;                  // == OpAddress
	uchar VersionH;                 // 0
	uchar Version;                  // protocol version, set to ProtocolVersion
	uchar Filler1;			// TalkToMe position in ArtPoll
	uchar Filler2;                  // The physical i/p 0-3. For Debug only


	uchar ShortName[ShortNameLength]; // null ignored
	uchar LongName[LongNameLength];   // null ignored
	uchar Swin[MaxNumPorts];   	// Low nibble is the port input
					// address wheel for this port. On
					// DMX-Hub, this is the front panel
					//  rotary switch.
					// Bit 7 hi = use data
					// Array size is fixed

	uchar Swout[MaxNumPorts];   	// Low nibble is the port output
					// address wheel for this port. On
					// DMX-Hub, this is the front panel
					//  rotary switch.
					// Bit 7 hi = use data
					// Array size is fixed

	uchar SwSub;		   	// Low nibble is the value of the sub-net
					// switch
					// Bit 7 hi = use data

	uchar SwVideo;		   	// Low nibble is the value of the video
					// output channel
					// Bit 7 hi = use data

        uchar   Command;                // see Acxx definition list



} T_ArtAddress;
*)

/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// Transmitted by Server to set or test the Node's custom IP settings.
//
// NB. This function is provided for specialist applications. Do not implement this functionality
//     unless really needed!!!
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
(*
typedef struct S_ArtIpProg {
	uchar ID[8];                    // protocol ID = "Art-Net"
	ushort OpCode;                  // == OpIpProg
	uchar VersionH;                 // 0
	uchar Version;                  // protocol version, set to ProtocolVersion
	uchar Filler1;			  // TalkToMe position in ArtPoll
	uchar Filler2;                  // The physical i/p 0-3. For Debug only
	uchar Command;			  // Bit fields as follows: (Set to zero to poll for IP info)
							// Bit 7 hi for any programming.
                                                        // Bit 6 hi = enable DHCP (overrides all lower bits.
							// Bit 5-4 not used, set to zero.
							// Bit 3 hi = Return all three paraameters to default. (This bit takes priority).
							// Bit 2 hi = Use custom IP in this packet.
							// Bit 1 hi = Use custom Subnet Mask in this packet.
							// Bit 0 hi = Use custom Port number in this packet.

	uchar Filler4;			  // Fill to word boundary.
	uchar ProgIpHi;			  // Use this IP if Command.Bit2
	uchar ProgIp2;
	uchar ProgIp1;
	uchar ProgIpLo;

	uchar ProgSmHi;			  // Use this Subnet Mask if Command.Bit1
	uchar ProgSm2;
	uchar ProgSm1;
	uchar ProgSmLo;

	uchar ProgPortHi;		  // Use this Port Number if Command.Bit0
	uchar ProgPortLo;

	uchar Spare1;			  // Set to zero, do not test in receiver.
	uchar Spare2;
	uchar Spare3;
	uchar Spare4;
	uchar Spare5;
	uchar Spare6;
	uchar Spare7;
	uchar Spare8;

} T_ArtIpProg;
*)

/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// Transmitted by Node in response to ArtIpProg.
//
// NB. This function is provided for specialist applications. Do not implement this functionality
//     unless really needed!!!
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
(*
typedef struct S_ArtIpProgReply {
	uchar ID[8];                    // protocol ID = "Art-Net"
	ushort OpCode;                  // == OpIpProgReply
	uchar VersionH;                 // 0
	uchar Version;                  // protocol version, set to ProtocolVersion
	uchar Filler1;
	uchar Filler2;
	uchar Filler3;			  // Fill to word boundary.
	uchar Filler4;			  // Fill to word boundary.

	uchar ProgIpHi;			  // The node's current IP Address
	uchar ProgIp2;
	uchar ProgIp1;
	uchar ProgIpLo;

	uchar ProgSmHi;			  // The Node's current Subnet Mask
	uchar ProgSm2;
	uchar ProgSm1;
	uchar ProgSmLo;

	uchar ProgPortHi;			  // The Node's current Port Number
	uchar ProgPortLo;

	uchar Status;			// Bit 6 set if DHCP enabled
	uchar Spare2;			// Set to zero, do not test in receiver.
	uchar Spare3;	
	uchar Spare4;
	uchar Spare5;
	uchar Spare6;	
	uchar Spare7;	
	uchar Spare8;	

} T_ArtIpProgReply;
*)

/////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// RDM Messages
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////



/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// Packet sent to request that Output Gateway node reply with ArtTodData packet. This is used
// to update RDM ToD (Table of Devices) throughout the network.
//
// 
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
(*
typedef struct S_ArtTodRequest {
	uchar ID[8];                    // protocol ID = "Art-Net"
	ushort OpCode;                  // == OpArtTodRequest
	uchar VersionH;                 // 0
	uchar Version;                  // protocol version, set to ProtocolVersion
	uchar Filler1;			  // TalkToMe position in ArtPoll
	uchar Filler2;                  // The physical i/p 0-3. For Debug only

	uchar Spare1;			  // Set to zero, do not test in receiver.
	uchar Spare2;	
	uchar Spare3;	
	uchar Spare4;	
	uchar Spare5;	
	uchar Spare6;	
	uchar Spare7;
	uchar Spare8;	

	uchar Command;			  // Always set to zero. See TodXxxx defines.


	uchar AdCount;			  // Number of DMX Port Addresses encoded in message. Max 32

	uchar Address[32];		  // Array of DMX Port Addresses that require ToD update.
							// Hi Nibble = Sub-Net
							// Lo Nibble = Port Address


} T_ArtTodRequest;
*)

/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// Packet is a response to ArtTodRequest and encodes changes in the Tod.
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//

(*
typedef struct S_ArtTodData {
	uchar ID[8];                    	// protocol ID = "Art-Net"
	ushort OpCode;                  	//
	uchar VersionH;                 	// 0
	uchar Version;                     	// protocol version, set to ProtocolVersion
	uchar RdmVer;			  	// = 0 for RDM Draft; =1 for RDM Standard V1.0
	uchar Port;                       	// The physical i/p 1-4.

	uchar Spare1;			  	// Set to zero, do not test in receiver.
	uchar Spare2;
	uchar Spare3;
	uchar Spare4;
	uchar Spare5;
	uchar Spare6;
	uchar Spare7;
	uchar Spare8;

	uchar CommandResponse;		  	// See TodXxxx defines.

	uchar Address;			  	// DMX Universe Addresse of this ToD.
						// Hi Nibble = Sub-Net
						// Lo Nibble = Port Address


	uchar UidTotalHi;			// Total number of UIDs in Node's ToD
	uchar UidTotalLo;

	uchar BlockCount;			// Counts multiple packets when UidTotal exceeds number encoded in a packet. Max 200

	uchar UidCount;			  	// Number of UIDs in this packet, also array of following field.

	T_Uid Tod[200];		  		// Array of 48 bit UIDs. (200 is max, actual array size is UidCount


} T_ArtTodData;
*)


/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// Packet used to force Node into full discovery.
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
(*
typedef struct S_ArtTodControl {
	uchar ID[8];                    // protocol ID = "Art-Net"
	ushort OpCode;                  // == OpArtTodControl
	uchar VersionH;                 // 0
	uchar Version;                  // protocol version, set to ProtocolVersion
	uchar Filler1;			  // TalkToMe position in ArtPoll
	uchar Filler2;                  // The physical i/p 0-3. For Debug only

	uchar Spare1;			  // Set to zero, do not test in receiver.
	uchar Spare2;
	uchar Spare3;
	uchar Spare4;
	uchar Spare5;
	uchar Spare6;
	uchar Spare7;
	uchar Spare8;

	uchar Command;			  // Command controls Node as follows:
							// See AtcXxxx defines.

	uchar Address;			  // DMX Port Addresses of this ToD.
							// Hi Nibble = Sub-Net
							// Lo Nibble = Port Address


} T_ArtTodControl;
*)

/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// Packet used for all non-discovery RDM messages.
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
(*
typedef struct S_ArtRdm {
	uchar ID[8];                    // protocol ID = "Art-Net"
	ushort OpCode;                  // == OpAddress
	uchar VersionH;                 // 0
	uchar Version;                  // protocol version, set to ProtocolVersion
	uchar DevRdmVer; 		// = 0 for RDM Draft; =1 for RDM Standard V1.0
	uchar Filler2;


	uchar Spare1;			// Set to zero, do not test in receiver.
	uchar Spare2;
	uchar Spare3;
	uchar Spare4;
	uchar Spare5;
	uchar Spare6;
	uchar Spare7;
	uchar Spare8;

	uchar Command;			  // Process command as follows:
							// See ArXxxx defines.

	uchar Address;			  // DMX Port Addresses that should action this command.
							// Hi Nibble = Sub-Net
							// Lo Nibble = Port Address

	T_RdmStd	Rdm;		  // The RDM message. Actual data length encoded as per RDM definition.


} T_ArtRdm;
*)

(*
#define RdmOffsetInArt (sizeof(T_ArtRdm) -sizeof(T_RdmStd))
*)

/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// Packet used for retrieving or setting compressed RDM sub-device data from RDM Proxy nodes.
// This is primarily used to retrieve lists of sub device start addresses or sub device sensor value
//
// This packet is used for both question and answer. Contents of CommandClass defines which
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
(*
#define RdmSubPayload 512
*)

(*
typedef struct S_ArtRdmSub {
	uchar ID[8];                    // protocol ID = "Art-Net"
	ushort OpCode;                  // == OpRdmSub
	uchar VersionH;                 // 0
	uchar Version;                  // protocol version, set to ProtocolVersion
	uchar Filler1;			// TalkToMe position in ArtPoll
	uchar Filler2;

	T_Uid Uid;                      // Uid of RDM device that is being queried.
	uchar Spare1;
        uchar CommandClass;             // Class of command - get / set as per rdm definitions
        ushort ParameterId;             // The command
        ushort SubDevice;               // Start device. 0 = root, 1 = first subdevice.
        ushort SubCount;                // Number of sub/devices. 0=do nothing. 1 is smallest valid range. 512 is max.
	uchar Spare2;
	uchar Spare3;
	uchar Spare4;
	uchar Spare5;
        ushort Data[RdmSubPayload];     // Data is cast as per contents.
                                        // Actual array length on the wire is dependent on Command Class:
                                        // SET or GET_RESPONSE = Data[SubCount]
                                        // GET or SET_RESPONSE = no Data[] in packet
                                        // If responder cannot reply in a simple packet, it sends multiple packets.
} T_ArtRdmSub;
*)




/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// Used to disable or enable Node DMX port inputs
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
(*
typedef struct S_ArtInput {
	uchar ID[8];                    // protocol ID = "Art-Net"
	ushort OpCode;                  // == OpInput
	uchar VersionH;                 // 0
	uchar Version;                  // protocol version, set to ProtocolVersion
	uchar Filler1;			// 0
	uchar Filler2;                  // 0
	uchar NumPortsH;                // 0
	uchar NumPorts;                 // 4 If num i/p ports is dif to output ports, return biggest


	uchar Input[MaxNumPorts];   	// Bit 0 = 0 to enable dmx input.
                                        // Bit 0 = 1 to disable input
                                        //  Power on default is enabled
                                        // Use NumPorts in ArtPollReply for array size.


} T_ArtInput;
*)


/////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// Video related packet structures
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
(*
typedef struct S_ArtVideoSetup {
	uchar ID[8];                    // protocol ID = "Art-Net"
	ushort OpCode;                  // == OpVideoSetup
	uchar VersionH;                 // 0
	uchar Version;                  // protocol version, set to ProtocolVersion
	uchar Filler1;			// 0
	uchar Filler2;                  // 0

	uchar Filler3;                  // 0
        uchar Filler4;                  // 0
	uchar Control;                  // 0 = local video, 1 = use ArtVideoData

        uchar FontHeight;               // Scan lines per char. 8-16 valid

        uchar FirstFont;                // First font to program  0-255

        uchar FontRange;                // Number fonts to program  1-(255-FirstFont)

	char WinFontName[MaxWinFontChar];
                                        // nearest windows font, null if not used
	uchar FontData[MaxFontChar*MaxFontHeight];
                                   	// font data, array defined to max size


} T_ArtVideoSetup;


typedef struct S_ArtVideoPalette {
	uchar ID[8];                    // protocol ID = "Art-Net"
	ushort OpCode;                  // == OpVideoPalette
	uchar VersionH;                 // 0
	uchar Version;                  // protocol version, set to ProtocolVersion
	uchar Filler1;			// 0
	uchar Filler2;                  // 0
	uchar ColourRed[MaxColourPalette];    // New red values, 0x00 - 0x3f
	uchar ColourGreen[MaxColourPalette];  // New green values, 0x00 - 0x3f
	uchar ColourBlue[MaxColourPalette];   // New blue values, 0x00 - 0x3f


} T_ArtVideoPalette;


typedef struct S_ArtVideoData {
	uchar ID[8];                    // protocol ID = "Art-Net"
	ushort OpCode;                  // == OpVideoData
	uchar VersionH;                 // 0
	uchar Version;                  // protocol version, set to ProtocolVersion
	uchar Filler1;			// 0
	uchar Filler2;                  // 0
	uchar PosX;                     // Start X Coord, 0 - VideoColumns-1
        uchar PosY;                     // Start Y Coord, 0 - VideoLines-1
        uchar LenX;                     // Number of char in each line, 0 - VideoColums-PosX
        uchar LenY;                     // Number of lines, 0 - VideoLines-PosY


        ushort Data[MaxVideoX*MaxVideoY];
                                        // New character data

} T_ArtVideoData;

*)


(*
/////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// The following packet is used to upload either firmware or UBEA to the Node. This packet
//  must NOT be used with broadcast address
//
// NB. The file data is assumed to contain the S_ArtFirmwareFile header
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
typedef struct S_ArtFirmwareMaster {
	uchar ID[8];                    // protocol ID = "Art-Net"
	ushort OpCode;                  // == OpFirmware
	uchar VersionH;                 // 0
	uchar Version;                  // protocol version, set to ProtocolVersion
	uchar Filler1;			  // To match ArtPoll
	uchar Filler2;                  // To match ArtPoll

      uchar Type;                     // 0x00 == First firmware packet
                                      // 0x01 == Firmware packet
                                      // 0x02 == Final firmware packet
						  // 0x03 == First UBEA packet
						  // 0x04 == UBEA packet
						  // 0x05 == Final UBEA packet

      uchar BlockId;                  // Firmware block counter 00 - ##

      uchar FirmwareLength3;         // The total number of words in the firmware plus the
                                      //  firmware header size. Eg: a 32K word upload including 530
                                      //  words of header == 0x8212. This is the file length

      uchar FirmwareLength2;
      uchar FirmwareLength1;
      uchar FirmwareLength0;

      uchar Spare[20];			  // Send as zero, receiver does not test

	ushort Data[512];               // hi / lo order. Meaning of this data is manufacturer specific


} T_ArtFirmwareMaster;

/////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// The following packet is used to upload or download user files to or from the Node. This packet
//  must NOT be used with broadcast address
//
// NB. There is no header embedded in the file
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
typedef struct S_ArtFileMaster {
	uchar ID[8];                    // protocol ID = "Art-Net"
	ushort OpCode;                  // == OpFile
	uchar VersionH;                 // 0
	uchar Version;                  // protocol version, set to ProtocolVersion
	uchar Filler1;			// To match ArtPoll
	uchar Filler2;                  // To match ArtPoll

        uchar Type;                     // 0x00 == First file packet
                                        // 0x01 == File packet
                                        // 0x02 == Final file packet

        uchar BlockId;                  // Firmware block counter 00 - ##

        uchar FileLength3;              // The total number of words in the file

        uchar FileLength2;
        uchar FileLength1;
        uchar FileLength0;

        uchar Name[14];                 // 8.3 file name null terminated

	uchar  ChecksumHi;
	uchar  ChecksumLo;

        uchar Spare[4];	                // Send as zero, receiver does not test

	ushort Data[512];               // hi / lo order. Meaning of this data is manufacturer specific


} T_ArtFileMaster;


/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// The following packet is used by Controller to Ack receipt of a file packet from a node. This packet
// must NOT be used with broadcast address
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
typedef struct S_ArtFileReply {
	uchar ID[8];                    // protocol ID = "Art-Net"
	ushort OpCode;                  // == OpFileFnReply
	uchar VersionH;                 // 0
	uchar Version;                  // protocol version, set to ProtocolVersion
	uchar Filler1;			  // To match ArtPoll
	uchar Filler2;                  // To match ArtPoll

        uchar Type;                     // 0x00 == Last packet received OK
                                        // 0x01 == All firmware received OK
                                        // 0xff == Error in download, Controller instructing Node to abort file send

        uchar Spare[21];		// Send as zero, Node does not test


} T_ArtFileReply;



/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// The following packet is used by Node to Ack receipt of a firmware or file packet from the master. This packet
// must NOT be used with broadcast address
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
typedef struct S_ArtFirmwareReply {
	uchar ID[8];                    // protocol ID = "Art-Net"
	ushort OpCode;                  // == OpFirmwareReply
	uchar VersionH;                 // 0
	uchar Version;                  // protocol version, set to ProtocolVersion
	uchar Filler1;			  // To match ArtPoll
	uchar Filler2;                  // To match ArtPoll

      uchar Type;                     // 0x00 == Last packet received OK
                                      // 0x01 == All firmware received OK
                                      // 0xff == Error in upload, Node aborting transfer

      uchar Spare[21];			  // Send as zero, Server does not test


} T_ArtFirmwareReply;


// The following structure defines the header for an Art-Net node firmware upload file (.alf or .alu)

typedef struct S_ArtFirmwareFile {
	uchar  ChecksumHi;
	uchar  ChecksumLo;
	uchar  VersionInfoHi;           // not used for UBEA files
	uchar  VersionInfoLo;           // Version no of encoded file
	char   UserName[30];
	ushort OemNames[256];
	ushort Spare[254];
	uchar  Length3;                 //
	uchar  Length2;
	uchar  Length1;
	uchar  Length0;


} T_ArtFirmwareFile;

// The following structure defines the header for any RDM device firmware upload file (.ald)

typedef struct S_ArtRdmFirmwareFile {
	uchar  ChecksumHi;
	uchar  ChecksumLo;
	uchar  VersionInfoHi;
	uchar  VersionInfoLo;
	char   UserName[30];
	ushort RdmModelId[256]; 	// list of Rdm ModelId's for which this firmware is valid
	uchar  RdmManufacturerIdHi;	// Rdm Manufacturer which this firmware is valid
	uchar  RdmManufacturerIdLo;
	ushort Spare[252];
	uchar  Length3;
	uchar  Length2;
	uchar  Length1;
	uchar  Length0;


} T_ArtRdmFirmwareFile;



/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// Status packet from Four-Play
//
// This is broadcast by Four-Play, Unicast by controller to program the product
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//

#define FpStatAutoRun   0       // Autobackup active - awaiting failure
#define FpStatAutoWait  1       // Autobackup active - failed
#define FpStatLoop      2       // Loop mode
#define FpStatPlay      3       // Play
#define FpStatPlayPause 4       // Play pause
#define FpStatPlayTrig  5       // Play awaiting trigger
#define FpStatRec       6       // Record
#define FpStatRecPause  7       // Record pause
#define FpStatRecTrig   8       // Record awaiting trigger
#define FpMax           9


typedef struct S_FpMac {
	uchar Name[10];
        uchar Mode;                     // trigger mode
        uchar Data1;
        uchar Data2;
} T_FpMac;


typedef struct S_ArtPollFpReply {
	uchar ID[8];                    // protocol ID = "Art-Net"
	ushort OpCode;                  // == OpPollFpReply
	T_Addr BoxAddr;                 // 0 if not yet configured

	uchar VersionInfoH;             // The node's current FIRMWARE VERS hi
	uchar VersionInfo;              // The node's current FIRMWARE VERS lo

	uchar Filler1;			// 0
	uchar Filler2;                  // 0

	uchar OemH;
        uchar Oem;			// Manufacturer code, bit 15 set if
                                        // extended features avail


        ushort EstaMan;			  // Reserved for ESTA manufacturer id lo, zero for now

	uchar ShortName[ShortNameLength];       // short name defaults to IP
	uchar LongName[LongNameLength];         // long name
	uchar StatusReport[LongNameLength];     // same as vdu status line

        uchar Flags;                    // bit 7 = 1 for master time sync
        uchar Prog;                     // == 0x81 to program, == 0x00 for information.

        uchar NumPorts;                  // number of ports implemented

	uchar PortStat[MaxExNumPorts];    // As per Stat defines

	uchar RxSource[MaxExNumPorts];    // bit 1 = 0 for DMX, = 1 for Art-Net

	uchar RxUniverse[MaxExNumPorts];  // sub-net and universe for each input

	uchar TxDest[MaxExNumPorts];      // bit 1 = 1 to enable network output

	uchar TxUniverse[MaxExNumPorts];  // sub-net and universe for each output

        uchar TrigChanHi;

        uchar TrigChanLo;

        uchar ElapsedTime[4];           // Hi byte first. Elapsed time in mS

        uchar CurrentFileTime[4];       // Hi byte first. Length of selected file in mS

        uchar TimeCode[4];              // Hi byte first. Received timecode

        uchar CurrentFile;

        uchar BootMode;

        uchar BootFile;

        uchar PanelLock;                // Bit 0=1 to lock out front panel

        uchar MidiChannel;

        uchar MidiNote;

        uchar RemoteMode;               // Bit 0=1 to disable remote trigger until file playback completed

	T_FpMac Macro[16];              // macro and remotes

        uchar Filler[32];               // Filler bytes, currently zero.

} T_ArtPollFpReply;



/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// Time & Date Sync
//
// This is used to time sync all Art-Net nodes on network
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//

typedef struct S_ArtTimeSync {
	uchar ID[8];                    // protocol ID = "Art-Net"
	ushort OpCode;                  // == OpInput
	uchar VersionH;                 // 0
	uchar Version;                  // protocol version, set to ProtocolVersion
	uchar Filler1;			// 0
	uchar Filler2;                  // 0

        uchar Prog;             /* ==0xaa to program settings, ==0x00 for information */

        uchar tm_sec;           /* Seconds */
        uchar tm_min;           /* Minutes */
        uchar tm_hour;          /* Hour (0--23) */
        uchar tm_mday;          /* Day of month (1--31) */
        uchar tm_mon;           /* Month (0--11) */
        uchar tm_year_hi;       /* Year (calendar year minus 1900) */
        uchar tm_year_lo;
        uchar tm_wday;          /* Weekday (0--6; Sunday = 0) */
        uchar tm_isdst;         /* 0 if daylight savings time is not in effect) */


} T_ArtTimeSync;


/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// Time Code
//
// This is used to time sync all Art-Net nodes on network
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//

typedef struct S_ArtTimeCode {
	uchar ID[8];                    // protocol ID = "Art-Net"
	ushort OpCode;                  // == OpInput
	uchar VersionH;                 // 0
	uchar Version;                  // protocol version, set to ProtocolVersion
	uchar Filler1;			// 0
	uchar Filler2;                  // 0

        uchar Frames;      		// 0 - 29 depending on Type
        uchar Seconds;			// 0 - 59
        uchar Minutes;			// 0 - 59
        uchar Hours;			// 0 - 23
        uchar Type; 			// 0 = Film (24fps), 1 = EBU (25fps), 2 = DF (29.97fps), 3 = SMPTE (30fps)


} T_ArtTimeCode;
*)

type
  TimeCodeType = (Film, EBU, DF, SMPTE);

  P_ArtTimeCode = ^T_ArtTimeCode;
  T_ArtTimeCode = packed record
    ID: array[1..8] of ansichar; // protocol ID = "Art-Net"
    OpCode: ushort; // == OpPoll
    VersionH, // 0
    Version: uchar; // protocol version, set to ProtocolVersion

    Filler1, Filler2: uchar;

    frames, seconds, minutes, hours, typ: uchar;
end;


(*
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// Keyboard / Trigger Info
//
// This is used to send remote key presses and triggers to network devices
//
// Transmit unicast for a specific node, or broadcast for all nodes.
//
// Receiving node must parse OemType. The data definitions of the key information
//  are product type specific based on this code.
//
// OemCode == OemGlobal defines the global command set
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//

// The following defines relate to the Key field when OemCode==OemGlobal

#define KeyAscii        0       //SubKey is an ASCII code to be processed. Data not used
#define KeyMacro        1       //SubKey is an Macro to be processed. Data not used
#define KeySoft         2       //SubKey is a product soft key
#define KeyAbsolute     3       //SubKey is an absolute show number to run

#define KeyPlay         10      //Device start playing current file
#define KeyPause        11      //Device pause current playback or record
#define KeyContinue     12      //Device continue current playback or record from current location
#define KeyPlayTrig     13      //Device enter play pause and await trigger
#define KeyRec          14      //Device start recording to current file
#define KeyRecTrig      15      //Device enter record pause and await trigger
#define KeyScanRev      16      //Scan reverse by number of frames defined in Data[0], enter play pause
#define KeyScanFwd      17      //Scan forward by number of frames defined in Data[0], enter play pause
#define KeyLocate       18      //Locate frames defined in Data[0]msb->Data[7]lsb, enter play pause
#define KeyEtoE         19      //Switch inputs to outputs configuration. Data[x] defines loop through state
                                //where first array entry is first DMX universe. 1= loop, 0=playback
#define KeyStop         20      //Device stop playback or record
#define KeyAutoRun      21      //Run in automatic mode


#define KeyCursUp        100     //Cursor Up
#define KeyCursDown      101     //Cursor Down
#define KeyCursLeft      102     //Cursor Left
#define KeyCursRight     103     //Cursor Right

typedef struct S_ArtTrigger {
	uchar ID[8];                    // protocol ID = "Art-Net"
	ushort OpCode;                  // == OpTrigger
	uchar VersionH;                 // 0
	uchar Version;                  // protocol version, set to ProtocolVersion
	uchar Filler1;			// 0
	uchar Filler2;                  // 0

	uchar OemH;
        uchar Oem;			// == 0xffff for the global command set


        uchar Key;                      // Key code
        uchar SubKey;
        uchar Data[64];

} T_ArtTrigger;


/////////////////////////////////////////////////////////////////////////////////////////////////////
//
// Directory data
//
// This is used to retrieve or set file information from a node
//
// Transmit unicast for a specific node, or broadcast for all nodes.
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//

#define AdComDir        0       //request directory info
#define AdComGet        1       //request file download

typedef struct S_ArtDirectory {
	uchar ID[8];                    // protocol ID = "Art-Net"
	ushort OpCode;                  // == OpDirectory
	uchar VersionH;                 // 0
	uchar Version;                  // protocol version, set to ProtocolVersion
	uchar Filler1;			// 0
	uchar Filler2;                  // 0

        uchar Command;
	uchar FileHi;
        uchar FileLo;			// File number requested or == 0xffff for all file data

} T_ArtDirectory;

typedef struct S_ArtDirectoryReply {
	uchar ID[8];                    // protocol ID = "Art-Net"
	ushort OpCode;                  // == OpDirectoryReply
	uchar VersionH;                 // 0
	uchar Version;                  // protocol version, set to ProtocolVersion
	uchar Filler1;			// 0
	uchar Filler2;                  // 0
        uchar Flags;                    // bit 7 = 1 if files exists

	uchar FileHi;
        uchar FileLo;			// File number: number consecutively from zero

        char Name83[16];               // 8.3 file name. Null if not used. Null terminated
        char Description[64];          // File description. Null if not used. Null terminated
        uchar Length[8];                // File length. Hi byte first. This is the byte count.
        uchar Data[64];                 // User data

} T_ArtDirectoryReply;


typedef struct S_ArtDirectoryList {
	T_ArtDirectoryReply  Dir[MaxUserFiles];   // List of all user files available from node

} T_ArtDirectoryList;




/////////////////////////////////////////////////////////////////////////////////////////////////////
//
//
// Strand Show-Net Deinitions
//
// Note: This information is taken from a combination of:
//
//       A) The original ShowNet document that was released by Strand.
//       B) Empirical tests on actual product.
//
// It should be noted that these two sources of information conflict!
// As Strand has decided not to publish the latest specification, information
//  is limited.
//
// Artistic Licence acknowledge all trade marks
//
/////////////////////////////////////////////////////////////////////////////////////////////////////
//
typedef struct S_ShowDmx {
	uchar SignatureHi;              // protocol ID = 0x80
        uchar SignatureLo;              // protocol ID = 0x8f
	uchar IP[4];	                // IP address, first entry in array is MSB.
        ushort NetSlot[4];              // The packet can contain up to 4 non contiguous blocks, this is the start channel of each.
        ushort SlotSize[4];             // The number of channels in each block, 0 if block not used
        ushort IndexBlock[5];           // Index into Data for each block of data
        uchar PacketCountHi;            // Packet count
        uchar PacketCountLo;            // Packet count
        uchar BlockD[4];                // No idea!
        uchar Name[9];                  // name of console
        uchar Data[MaxDataLength];
} T_ShowDmx;



typedef struct S_Udp {
	ushort  SourcePort;
        ushort  DestPort;
        ushort  Length;
        ushort  Checksum;
        unsigned char UdpData[1500];
        }T_Udp;


typedef struct {
  AnsiString SourceAddress;
  int SourcePort;
  AnsiString DestinationAddress;
  int DestinationPort;
  int IPVersion;
  int TOS;
  int Id;
  int Flags;
  int Offset;
  int TTL;
  int Checksum;
  int IPProtocol;
  AnsiString Payload;
} T_NetPacket;



#endif

*)

implementation

end.
