Date: Sun, 2 Aug 2009 19:11:30 +0200 (CEST)
From: Olivier Cloirec <olivier.cloirec@free.fr>
Message-ID: <1800400433.3510771249233090866.JavaMail.root@zimbra1-e1.priv.proxad.net>
In-Reply-To: <1679360194.3510751249233085583.JavaMail.root@zimbra1-e1.priv.proxad.net>
Subject: Re: nosy with PCILynx (not v2)
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_105409_294723580.1249233090825"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

------=_Part_105409_294723580.1249233090825
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Once again, I forgot the files...=20

----- "Olivier Cloirec" <olivier.cloirec@free.fr> a =C3=A9crit :=20
> Some tests with debug info:=20
> For each test, I did a ffado-test ListDevices ; ffado-test Discover ; ffa=
do-test --verbose=3D8 Discover and I add a nosy dump if possible.=20
> (1) Audio -- PCILynx -- OHCI (PCILynx unpowered)=20
> (2) Audio -- PCILynx -- OHCI (on the same host / no module for PCILynx)=20
> (3) Audio -- PCILynx -- OHCI (on the same host / nosy module for PCILynx)=
=20
> (4) Audio -- OHCI=20
>=20
> (1), (2), (3) seems to have the same behavior.=20
> If I do a test like Audio -- OHCI -- PCILynx, I get a merge of (4) and (3=
)=20
> I can't test OHCI -- Audio -- PCILynx since my audio device only has 1 po=
rt.=20
>=20
> Hope that helps somewhat. Since I'm more a IEEE1394 "user" than developer=
, perhaps, I could move to a ffado subject as suggested?=20
>=20
> --=20
> Olivier=20
>=20
> ----- "Olivier Cloirec" <olivier.cloirec@free.fr> a =C3=A9crit :=20
> > Hi Jonathan,=20
> >=20
> > Actually, it's likely to be a init issue in my ohci1394 module.=20
> > When I unload and reload it, it's OK, I will confirm later that it work=
s too with libraw1394 2.x=20
> > For now, I'm grabbing more debug info from "ffado-test" and I will post=
 it when done.=20
> >=20
> > The powered off PCILynx adapter (or without nosy module) works as expec=
ted: OHCI sees 2 nodes that seems to be PCILynx adapter itself and the audi=
o device.=20
> > However, when nosy is started, it only gets request packets from OHCI (=
when I do a ffado-test, or when I power on the audio device), not from the =
audio device so perhaps Hercules 16/12 fw devices doesn't deals great with =
PCILynx (cable or power problem as suggested earlier)?=20
> >=20
> > Regards,=20
> > Olivier=20
>=20
> >=

------=_Part_105409_294723580.1249233090825
Content-Type: text/plain; name=test01.txt
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename=test01.txt

Audio -- PCILynx -- OHCI (on the same host / PCILynx unpowered)

Plug tests # ./ffado-test ListDevices
-----------------------------------------------
FFADO test and diagnostic utility
Part of the FFADO project -- www.ffado.org
Version: 2.999.0-1602M
(C) 2008, Daniel Wagner, Pieter Palmers
This program comes with ABSOLUTELY NO WARRANTY.
-----------------------------------------------

=== 1394 PORT 0 ===
  Node id  GUID                  VendorId     ModelId   Vendor - Model
00449585962: Error (configrom.cpp)[ 150] initialize: Could not parse config rom of node 0 on port 0
no message buffer overruns



Plug tests # ./ffado-test Discover
-----------------------------------------------
FFADO test and diagnostic utility
Part of the FFADO project -- www.ffado.org
Version: 2.999.0-1602M
(C) 2008, Daniel Wagner, Pieter Palmers
This program comes with ABSOLUTELY NO WARRANTY.
-----------------------------------------------

00361720110: Debug (devicemanager.cpp)[ 358] discover: Starting discovery...
00366783095: Error (configrom.cpp)[ 150] initialize: Could not parse config rom of node 0 on port 0
00366783363: Debug (devicemanager.cpp)[ 402] discover: Could not read config rom from device (node id 0). Skip device discovering for this node
00366807096: Error (configrom.cpp)[ 150] initialize: Could not parse config rom of node 1 on port 0
00366807326: Debug (devicemanager.cpp)[ 402] discover: Could not read config rom from device (node id 1). Skip device discovering for this node
00371871263: Error (configrom.cpp)[ 150] initialize: Could not parse config rom of node 0 on port 0
00371871491: Debug (devicemanager.cpp)[ 577] discover: Could not read config rom from device (node id 0). Skip device discovering for this node
00371895274: Error (configrom.cpp)[ 150] initialize: Could not parse config rom of node 1 on port 0
00371895501: Debug (devicemanager.cpp)[ 577] discover: Could not read config rom from device (node id 1). Skip device discovering for this node
00371895643: Debug (devicemanager.cpp)[ 665] discover: Discovery finished...
00371895788: Debug (devicemanager.cpp)[1170] showDeviceInfo: ===== Device Manager =====
00371895982: Debug (Element.cpp)[ 121] show: Element DeviceManager
00371896123: Debug (devicemanager.cpp)[1178] showDeviceInfo: --- IEEE1394 Service  0 ---
Iso handler info:
Dumping IsoHandlerManager Stream handler information...
 State: 2
no message buffer overruns


Plug test # ./ffado-test --verbose=8 Discover
-----------------------------------------------
FFADO test and diagnostic utility
Part of the FFADO project -- www.ffado.org
Version: 2.999.0-1602M
(C) 2008, Daniel Wagner, Pieter Palmers
This program comes with ABSOLUTELY NO WARRANTY.
-----------------------------------------------

08418: Debug (Configuration.cpp)[  63] openFile: Could not open file: ~/.ffado/configuration
01118210860: Debug (devicemanager.cpp)[ 194] initialize: Found 1 firewire adapters (ports)
01118211098: Debug (IsoHandlerManager.cpp)[1131] setVerboseLevel: Setting verbose level to 8...
01118211180: Debug (ieee1394service.cpp)[1513] setVerboseLevel: Setting verbose level to 8...
01118211286: Debug (ieee1394service.cpp)[ 422] setThreadParameters: Switching IsoManager to (rt=0, prio=1)
01118211342: Debug (IsoHandlerManager.cpp)[ 528] setThreadParameters: (0x80534e0) switch to: (rt=0, prio=1)...
01118211470: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase
01118211572: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase
01118211615: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase' not found
01118211705: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase_xmit
01118211786: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase_xmit
01118211835: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase_xmit' not found
01118211911: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase_recv
01118212002: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase_recv
01118212041: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase_recv' not found
01118212085: Debug (ieee1394service.cpp)[ 428] setThreadParameters: Switching CycleTimerHelper to (rt=0, prio=1)
01118212127: Debug (CycleTimerHelper.cpp)[ 231] setThreadParameters: (0x8053520) switch to: (rt=0, prio=1)...
01118212239: Debug (Watchdog.cpp)[ 200] start: (0x80536b0) Starting watchdog...
01118212286: Debug (Watchdog.cpp)[ 201] start: Create hartbeat task/thread for 0x80536b0...
01118212349: Debug (Watchdog.cpp)[ 215] start:  hartbeat task: 0x80536e8, thread 0x8053720...
01118212387: Debug (Watchdog.cpp)[ 217] start: Create check task/thread for 0x80536b0...
01118212437: Debug (Watchdog.cpp)[ 231] start:  check task: 0x8053770, thread 0x80537a8...
01118212478: Debug (PosixMutex.cpp)[  94] Lock: (WDGHBT, 0x8053748) lock
01118212598: Debug (PosixMutex.cpp)[  94] Lock: (WDGHBT, 0x8053748) lock
01118212645: Debug (PosixMutex.cpp)[ 180] Unlock: (WDGHBT, 0x8053748) unlock
01118212693: Debug (PosixMutex.cpp)[  94] Lock: (WDGCHK, 0x80537d0) lock
01118212826: Debug (PosixMutex.cpp)[  94] Lock: (WDGCHK, 0x80537d0) lock
01118212880: Debug (PosixMutex.cpp)[ 180] Unlock: (WDGCHK, 0x80537d0) unlock
01118212918: Debug (Watchdog.cpp)[ 249] start: (0x80536b0) Watchdog running...
01118213191: Debug (PosixMutex.cpp)[  94] Lock: (BUSRST, 0x8055b00) lock
01118213313: Debug (PosixMutex.cpp)[  94] Lock: (BUSRST, 0x8055b00) lock
01118213370: Debug (PosixMutex.cpp)[ 180] Unlock: (BUSRST, 0x8055b00) unlock
01118213408: Debug (PosixMutex.cpp)[  94] Lock: (ARMSTD, 0x8055b88) lock
01118212962: Debug (PosixMutex.cpp)[ 180] Unlock: (WDGCHK, 0x80537d0) unlock
01118212745: Debug (PosixMutex.cpp)[ 180] Unlock: (WDGHBT, 0x8053748) unlock
01118213669: Debug (PosixMutex.cpp)[  94] Lock: (ARMSTD, 0x8055b88) lock
01118213716: Debug (PosixMutex.cpp)[ 180] Unlock: (ARMSTD, 0x8055b88) unlock
01118213762: Debug (PosixMutex.cpp)[  94] Lock: (ARMRT, 0x8055c10) lock
01118213863: Debug (PosixMutex.cpp)[  94] Lock: (ARMRT, 0x8055c10) lock
01118213914: Debug (PosixMutex.cpp)[ 180] Unlock: (ARMRT, 0x8055c10) unlock
01118214054: Debug (ieee1394service.cpp)[ 331] initialize: This system supports the raw1394_read_cycle_timer call, using it.
01118214333: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.min_split_timeout_usecs
01118214448: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.min_split_timeout_usecs
01118214505: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.min_split_timeout_usecs' not found
01118214550: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01118214599: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01118214639: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01118214679: Debug (ieee1394service.cpp)[ 965] getSplitTimeoutUsecs: reading SPLIT_TIMEOUT on node 0x2...
01118215808: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC2, addr = 0x0000FFFFF0000018, length = 1
    0: 01000000 
01118215963: Debug (ieee1394service.cpp)[ 972] getSplitTimeoutUsecs:  READ HI: 0x01000000
01118216997: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC2, addr = 0x0000FFFFF000001C, length = 1
    0: 00000000 
01118217138: Debug (ieee1394service.cpp)[ 979] getSplitTimeoutUsecs:  READ LO: 0x00000000
01118217174: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01118217214: Debug (ieee1394service.cpp)[ 372] initialize: Minimum SPLIT_TIMEOUT: 1000000. Current: 1000000
01118217256: Debug (CycleTimerHelper.cpp)[ 116] Start: Start 0x8053520...
01118217306: Debug (CycleTimerHelper.cpp)[ 149] initValues: (0x8053520) Init values...
01118217341: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01118217379: Debug (CycleTimerHelper.cpp)[ 156] initValues: Read CTR...
01118217420: Debug (CycleTimerHelper.cpp)[ 167] initValues:  read : CTR:  2880686932, local:  1249228895152169
01118217462: Debug (CycleTimerHelper.cpp)[ 173] initValues:   ctr   : 0xABB3CB54  2110380884 (085s 6972cy 2900ticks)
01118217551: Debug (CycleTimerHelper.cpp)[ 179] initValues: requesting DLL re-init...
01118213458: Debug (PosixMutex.cpp)[ 180] Unlock: (BUSRST, 0x8055b00) unlock
01118213794: Debug (PosixMutex.cpp)[ 180] Unlock: (ARMSTD, 0x8055b88) unlock
01118214150: Debug (PosixMutex.cpp)[ 180] Unlock: (ARMRT, 0x8055c10) unlock
01118221648: Debug (CycleTimerHelper.cpp)[ 308] initDLL:  (0x8053520) First run
01118221702: Debug (CycleTimerHelper.cpp)[ 310] initDLL:   DLL bandwidth: 0.500000 Hz (rel: 0.100000)
01118221773: Debug (CycleTimerHelper.cpp)[ 313] initDLL:   usecs/update: 200000, ticks/update: 4915200, m_dll_e2: 4915200.000000
01118221823: Debug (CycleTimerHelper.cpp)[ 316] initDLL:   usecs current: 1249228895156378.000000, next: 1249228895356378.000000
01118221870: Debug (CycleTimerHelper.cpp)[ 319] initDLL:   ticks current: 2110484343.000000, next: 2115399543.000000
01118221927: Debug (CycleTimerHelper.cpp)[ 188] initValues: ready...
01118221958: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01118222022: Debug (Watchdog.cpp)[ 281] registerThread: (0x80536b0) Adding thread 0x8055e70
01118222128: Debug (PosixMutex.cpp)[  94] Lock: (CTRHLP, 0x8055e98) lock
01118222245: Debug (PosixMutex.cpp)[  94] Lock: (CTRHLP, 0x8055e98) lock
01118222294: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRHLP, 0x8055e98) unlock
01118222344: Debug (IsoHandlerManager.cpp)[1131] setVerboseLevel: Setting verbose level to 8...
01118222403: Debug (IsoHandlerManager.cpp)[ 569] init: Initializing ISO manager 0x80534e0...
01118222519: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase
01118222609: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase
01118222660: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase' not found
01118222740: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase_xmit
01118222826: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase_xmit
01118222898: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase_xmit' not found
01118222992: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase_recv
01118223074: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase_recv
01118223122: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase_recv' not found
01118223204: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.isotask_activity_timeout_usecs
01118223296: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.isotask_activity_timeout_usecs
01118223334: Debug (Configuration.cpp)[ 268] getValueForSetting: path 'ieee1394.isomanager.isotask_activity_timeout_usecs' not found
01118223377: Debug (IsoHandlerManager.cpp)[ 590] init: Create iso thread for 0x80534e0 transmit...
01118223418: Debug (IsoHandlerManager.cpp)[ 445] setVerboseLevel: Setting verbose level to 8...
01118223470: Debug (Thread.h)[ 124] setVerboseLevel: (ISOXMT) Setting verbose level to 8...
01118223507: Debug (IsoHandlerManager.cpp)[ 609] init: Create iso thread for 0x80534e0 receive...
01118223547: Debug (IsoHandlerManager.cpp)[ 445] setVerboseLevel: Setting verbose level to 8...
01118223590: Debug (Thread.h)[ 124] setVerboseLevel: (ISORCV) Setting verbose level to 8...
01118223635: Debug (Watchdog.cpp)[ 281] registerThread: (0x80536b0) Adding thread 0x80560c0
01118223689: Debug (Watchdog.cpp)[ 281] registerThread: (0x80536b0) Adding thread 0x8056230
01118223739: Debug (PosixThread.cpp)[ 157] Start: (ISOXMT) Create non RT thread 0x80560c0
01118223775: Debug (PosixMutex.cpp)[  94] Lock: (ISOXMT, 0x80560e8) lock
01118223885: Debug (PosixMutex.cpp)[  94] Lock: (ISOXMT, 0x80560e8) lock
01118223930: Debug (PosixMutex.cpp)[ 180] Unlock: (ISOXMT, 0x80560e8) unlock
01118223974: Debug (PosixThread.cpp)[ 157] Start: (ISORCV) Create non RT thread 0x8056230
01118224035: Debug (PosixMutex.cpp)[  94] Lock: (ISORCV, 0x8056258) lock
01118224122: Debug (PosixMutex.cpp)[  94] Lock: (ISORCV, 0x8056258) lock
01118224165: Debug (PosixMutex.cpp)[ 180] Unlock: (ISORCV, 0x8056258) unlock
01118224209: Debug (ieee1394service.cpp)[ 422] setThreadParameters: Switching IsoManager to (rt=0, prio=1)
01118224263: Debug (IsoHandlerManager.cpp)[ 528] setThreadParameters: (0x80534e0) switch to: (rt=0, prio=1)...
01118224372: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase
01118224456: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase
01118224508: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase' not found
01118224586: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase_xmit
01118224677: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase_xmit
01118224715: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase_xmit' not found
01118224801: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase_recv
01118224878: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase_recv
01118224925: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase_recv' not found
01118224960: Debug (PosixThread.cpp)[ 245] DropRealTime: (ISOXMT, 0x80560c0) Drop realtime
01118225045: Debug (PosixThread.cpp)[ 245] DropRealTime: (ISORCV, 0x8056230) Drop realtime
01118225085: Debug (ieee1394service.cpp)[ 428] setThreadParameters: Switching CycleTimerHelper to (rt=0, prio=1)
01118225129: Debug (CycleTimerHelper.cpp)[ 231] setThreadParameters: (0x8053520) switch to: (rt=0, prio=1)...
01118225193: Debug (PosixThread.cpp)[ 245] DropRealTime: (CTRHLP, 0x8055e70) Drop realtime
01118225243: Debug (ieee1394service.cpp)[1612] setThreadParameters: (0x8055bc8) switch to: (rt=0, prio=1)...
01118225277: Debug (PosixThread.cpp)[ 245] DropRealTime: (ARMRT, 0x8055be8) Drop realtime
01118225403: Debug (ieee1394service.cpp)[1224] addBusResetHandler: Adding busreset handler (0x80563d8)
01118225457: Debug (Element.cpp)[ 129] setVerboseLevel: Setting verbose level to 8...
01118225552: Debug (StreamProcessorManager.cpp)[1491] setVerboseLevel: Setting verbose level to 8...
01118225613: Debug (Thread.h)[ 124] setVerboseLevel: (ISOXMT) Setting verbose level to 8...
01118225655: Debug (IsoHandlerManager.cpp)[ 445] setVerboseLevel: Setting verbose level to 8...
01118225687: Debug (Thread.h)[ 124] setVerboseLevel: (ISORCV) Setting verbose level to 8...
01118225726: Debug (IsoHandlerManager.cpp)[ 445] setVerboseLevel: Setting verbose level to 8...
01118225756: Debug (IsoHandlerManager.cpp)[1131] setVerboseLevel: Setting verbose level to 8...
01118225797: Debug (ieee1394service.cpp)[1513] setVerboseLevel: Setting verbose level to 8...
01118225830: Debug (devicemanager.cpp)[1165] setVerboseLevel: Setting verbose level to 8...
01118225878: Debug (devicemanager.cpp)[ 358] discover: Starting discovery...
01118225957: Debug (Element.cpp)[ 129] setVerboseLevel: Setting verbose level to 8...
01118226006: Debug (StreamProcessorManager.cpp)[1491] setVerboseLevel: Setting verbose level to 8...
01118226045: Debug (Thread.h)[ 124] setVerboseLevel: (ISOXMT) Setting verbose level to 8...
01118226084: Debug (IsoHandlerManager.cpp)[ 445] setVerboseLevel: Setting verbose level to 8...
01118226114: Debug (Thread.h)[ 124] setVerboseLevel: (ISORCV) Setting verbose level to 8...
01118226152: Debug (IsoHandlerManager.cpp)[ 445] setVerboseLevel: Setting verbose level to 8...
01118226181: Debug (IsoHandlerManager.cpp)[1131] setVerboseLevel: Setting verbose level to 8...
01118226222: Debug (ieee1394service.cpp)[1513] setVerboseLevel: Setting verbose level to 8...
01118226255: Debug (devicemanager.cpp)[1165] setVerboseLevel: Setting verbose level to 8...
01118226319: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01118226361: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01118226405: Debug (devicemanager.cpp)[ 385] discover: Probing node 0...
01118226438: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01118226481: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01118226587: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01118222382: Debug (CycleTimerHelper.cpp)[ 195] Init: Initialize 0x8053520...
01118229575: Debug (ieee1394service.cpp)[1224] addBusResetHandler: Adding busreset handler (0x8055f58)
01118229654: Debug (PosixThread.cpp)[  78] ThreadHandler: (CTRHLP) ThreadHandler: start 0x8055e70
01118229692: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRHLP, 0x8055e98) unlock
01118229737: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01118229789: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01118229849: Debug (CycleTimerHelper.cpp)[ 393] Execute: (0x8053520) have to retry CTR read, diff unrealistic: diff: -1035041858, max: +/- 3072 (try: 10) 0
01118224018: Debug (PosixThread.cpp)[  78] ThreadHandler: (ISOXMT) ThreadHandler: start 0x80560c0
01118229931: Debug (PosixMutex.cpp)[ 180] Unlock: (ISOXMT, 0x80560e8) unlock
01118229968: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118224246: Debug (PosixThread.cpp)[  78] ThreadHandler: (ISORCV) ThreadHandler: start 0x8056230
01118230066: Debug (PosixMutex.cpp)[ 180] Unlock: (ISORCV, 0x8056258) unlock
01118230108: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118233516: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01118233578: Debug (CycleTimerHelper.cpp)[ 308] initDLL:  (0x8053520) First run
01118233618: Debug (CycleTimerHelper.cpp)[ 310] initDLL:   DLL bandwidth: 0.500000 Hz (rel: 0.100000)
01118233715: Debug (CycleTimerHelper.cpp)[ 313] initDLL:   usecs/update: 200000, ticks/update: 4915200, m_dll_e2: 4915200.000000
01118233764: Debug (CycleTimerHelper.cpp)[ 316] initDLL:   usecs current: 1249228895168324.000000, next: 1249228895368324.000000
01118233819: Debug (CycleTimerHelper.cpp)[ 319] initDLL:   ticks current: 2110777951.000000, next: 2115693151.000000
01118233875: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2110785282 - DLL 2110785299 = -000000017 (lead)
01118233923: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01118233974: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01118234025: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228895368324/1249228895368324.000000 (now: 1249228895168774, diff=199550) ...
01118241508: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118241574: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118253504: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118253555: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118265504: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118265554: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118277508: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118277556: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118289505: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118289551: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118301505: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118301554: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118313505: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118313554: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118325506: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118325558: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118337508: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118337565: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118349507: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118349557: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118361507: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118361558: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118373507: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118373556: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118385507: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118385557: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118397565: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118397642: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118409509: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118409559: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118421509: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118421559: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118433519: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118433571: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118437516: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01118437562: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01118437611: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01118437714: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2115795080 - DLL 2115794850 = 0000000230 (lag)
01118437762: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01118437808: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01118437848: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228895568324/1249228895568324.000000 (now: 1249228895372597, diff=195727) ...
01118445512: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118445559: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118457509: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118457553: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118469510: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118469553: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118481511: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118481553: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118493511: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118493553: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118505511: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118505551: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118517512: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118517553: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118529512: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118529553: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118541512: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118541553: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118553512: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118553553: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118565511: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118565553: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118577513: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118577555: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118589513: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118589553: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118601514: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118601554: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118613514: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118613555: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118625515: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118625555: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118637520: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01118637557: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01118637612: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01118637657: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2120709152 - DLL 2120708861 = 0000000291 (lag)
01118637705: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01118637740: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01118637788: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228895768324/1249228895768324.000000 (now: 1249228895572537, diff=195787) ...
01118637850: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118637900: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118649516: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118649571: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118661516: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118661567: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118673516: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118673565: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118685517: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118685569: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118697517: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118697568: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118709519: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118709577: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118721517: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118721568: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118733518: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118733567: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118745518: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118745567: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118757519: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118757571: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118769519: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118769567: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118781520: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118781569: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118793520: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118793569: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118805520: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118805568: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118817520: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118817571: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118829521: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118829571: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118837525: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01118837571: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01118837617: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01118837673: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2125624977 - DLL 2125624795 = 0000000182 (lag)
01118837710: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01118837755: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01118837793: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228895968324/1249228895968324.000000 (now: 1249228895772542, diff=195782) ...
01118841526: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118841570: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118853521: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118853562: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118865522: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118865563: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118877522: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118877590: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118889522: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118889564: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118901521: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118901562: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118913523: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118913564: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118925523: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118925564: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118937524: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118937565: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118949524: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118949566: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118961525: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118961568: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118973525: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118973566: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118985525: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118985565: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01118997524: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01118997564: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119009526: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119009570: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119021526: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119021567: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119033573: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119033623: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119037533: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01119037571: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01119037628: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01119037672: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2130540419 - DLL 2130540343 = 0000000076 (lag)
01119037719: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01119037753: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01119037801: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228896168324/1249228896168324.000000 (now: 1249228895972550, diff=195774) ...
01119045529: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119045582: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119057528: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119057578: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119069529: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119069580: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119081529: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119081579: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119093529: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119093579: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119105528: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119105604: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119117529: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119117584: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119129530: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119129580: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119141530: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119141586: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119153529: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119153578: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119165530: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119165580: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119177541: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119177594: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119189532: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119189582: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119201531: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119201581: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119213532: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119213581: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119225532: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119225582: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119233548: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC0, addr = 0x0000FFFFF0000400, length = 1
01119233597: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01119237542: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01119237588: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01119237635: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01119237688: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2135456276 - DLL 2135456309 = -000000033 (lead)
01119237727: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01119237770: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01119237810: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228896368324/1249228896368324.000000 (now: 1249228896172559, diff=195765) ...
01119237884: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119237926: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119237981: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01119249543: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119249626: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119261534: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119261587: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119273534: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119273583: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119285536: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119285588: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119297535: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119297585: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119309535: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119309582: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119321536: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119321621: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119333537: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119333586: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119345539: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119345595: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119357537: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119357588: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119369537: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119369586: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119381538: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119381587: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119393537: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119393587: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119405540: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119405605: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119417537: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119417588: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119429540: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119429590: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119437542: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01119437593: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01119437643: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01119437700: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2140372006 - DLL 2140372074 = -000000068 (lead)
01119437752: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01119437796: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01119437837: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228896568324/1249228896568324.000000 (now: 1249228896372586, diff=195738) ...
01119441545: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119441591: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119453539: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119453581: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119465540: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119465582: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119477541: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119477583: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119489540: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119489582: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119501540: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119501581: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119513541: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119513582: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119525543: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119525585: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119537542: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119537583: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119549539: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119549581: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119561543: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119561587: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119573544: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119573585: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119585542: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119585582: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119597543: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119597585: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119609543: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119609585: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119621545: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119621587: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119633544: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119633587: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119637548: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01119637585: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01119637640: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01119637684: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2145287063 - DLL 2145287142 = -000000079 (lead)
01119637730: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01119637764: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01119637812: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228896768324/1249228896768324.000000 (now: 1249228896572561, diff=195763) ...
01119645546: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119645599: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119657545: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119657595: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119669547: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119669596: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119681546: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119681597: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119693546: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119693596: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119705548: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119705607: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119717548: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119717604: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119729547: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119729597: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119741547: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119741597: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119753548: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119753597: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119765549: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119765599: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119777551: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119777602: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119789549: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119789628: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119801549: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119801600: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119813551: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119813601: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119825549: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119825599: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119837556: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01119837603: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01119837650: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01119837704: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2150203021 - DLL 2150203051 = -000000030 (lead)
01119837743: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01119837789: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01119837829: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228896968324/1249228896968324.000000 (now: 1249228896772577, diff=195747) ...
01119837905: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119837946: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119849551: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119849594: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119861553: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119861594: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119873551: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119873593: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119885552: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119885594: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119897552: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119897593: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119909554: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119909596: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119921563: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119921606: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119933553: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119933594: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119945554: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119945594: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119957555: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119957597: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119969554: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119969596: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119981554: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119981595: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01119993553: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01119993596: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120005556: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120005601: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120017555: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120017647: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120029556: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120029598: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120037560: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01120037609: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01120037667: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01120037713: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2155118680 - DLL 2155118688 = -000000008 (lead)
01120037763: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01120037799: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01120037848: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228897168324/1249228897168324.000000 (now: 1249228896972596, diff=195728) ...
01120041563: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120041617: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120053559: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120053609: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120065557: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120065605: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120077557: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120077606: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120089558: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120089606: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120101559: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120101608: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120113558: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120113608: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120125559: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120125611: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120137559: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120137610: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120149561: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120149611: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120161560: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120161610: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120173560: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120173611: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120185561: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120185611: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120197561: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120197610: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120209561: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120209611: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120217563: Debug (Watchdog.cpp)[ 119] Execute: (0x80536e8) watchdog 0x80536b0 hartbeat
01120221639: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120221699: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120233564: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120233621: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120237568: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01120237641: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01120237703: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01120237749: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2160035014 - DLL 2160035006 = 0000000008 (lag)
01120237796: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01120237832: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01120237879: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228897368324/1249228897368324.000000 (now: 1249228897172628, diff=195696) ...
01120245576: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120245639: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC0, addr = 0x0000FFFFF0000400, length = 1
01120245695: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01120245677: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120249600: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01120257572: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120261566: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120269562: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120273563: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120281562: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120285563: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120293562: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120297565: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120305562: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120309564: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120317563: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120321562: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120329561: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120333563: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120341563: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120345567: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120353589: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120357567: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120365564: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120369566: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120377564: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120381566: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120389565: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120393567: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120401569: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120405568: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120413565: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120417578: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120425564: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120429566: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120437573: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01120437612: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01120437670: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01120437717: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2164949687 - DLL 2164949678 = 0000000009 (lag)
01120437765: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01120437832: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01120437881: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228897568324/1249228897568324.000000 (now: 1249228897372630, diff=195694) ...
01120437950: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120441576: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120449567: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120453569: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120461567: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120465570: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120473567: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120477570: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120485568: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120489571: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120497568: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120501570: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120509568: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120513571: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120521568: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120525570: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120533569: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120537571: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120545569: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120549571: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120557570: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120561572: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120569570: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120573572: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120581570: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120585574: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120593571: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120597573: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120605571: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120609573: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120617571: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120621573: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120629572: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120633574: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120637577: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01120637622: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01120637669: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01120637721: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2169865240 - DLL 2169865236 = 0000000004 (lag)
01120637759: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01120637803: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01120637842: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228897768324/1249228897768324.000000 (now: 1249228897572591, diff=195733) ...
01120641579: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120645575: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120653573: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120657575: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120665584: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120669574: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120677573: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120681576: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120689574: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120693575: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120701603: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120705577: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120713574: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120717576: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120725575: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120729578: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120737575: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120741577: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120749575: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120753577: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120761576: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120765577: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120773576: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120777582: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120785577: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120789578: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120797577: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120801578: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120809577: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120813579: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120821578: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120825581: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120833578: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120837586: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01120837632: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01120837679: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01120837733: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2174780985 - DLL 2174780986 = -000000001 (lead)
01120837772: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01120837816: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01120837857: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228897968324/1249228897968324.000000 (now: 1249228897772606, diff=195718) ...
01120837930: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120845736: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120849580: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120857579: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120861581: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120869578: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120873580: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120881577: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120885581: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120893580: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120897581: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120905580: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120909581: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120917581: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120921584: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120929580: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120933583: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120941581: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120945583: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120953581: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120957583: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120965582: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120969585: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120977582: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120981584: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01120989582: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01120993584: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121001585: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121005585: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121013583: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121017586: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121025583: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121029586: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121037589: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01121037636: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01121037684: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01121037739: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2179696591 - DLL 2179696589 = 0000000002 (lag)
01121037778: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01121037824: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01121037865: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228898168324/1249228898168324.000000 (now: 1249228897972613, diff=195711) ...
01121037939: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121041589: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121049585: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121053586: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121061585: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121065588: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121073585: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121077587: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121085586: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121089588: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121097586: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121101588: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121109586: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121113590: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121121587: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121125588: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121133587: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121137589: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121145587: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121149588: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121157587: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121161599: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121169588: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121173589: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121181588: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121185590: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121193588: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121197590: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121205589: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121209592: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121217590: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121221591: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121229590: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121233596: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01121233642: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01121233688: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01121233744: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2184513841 - DLL 2184513858 = -000000017 (lead)
01121233783: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01121233829: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01121233869: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228898368324/1249228898368324.000000 (now: 1249228898168618, diff=199706) ...
01121233940: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121241591: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121245592: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121253590: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121257611: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC0, addr = 0x0000FFFFF0000400, length = 1
01121257667: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01121257650: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121261628: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01121265606: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121273592: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121277597: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121285591: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121289593: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121297592: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121301592: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121309591: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121313592: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121321592: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121325594: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121333593: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121337595: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121345593: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121349595: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121357594: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121361595: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121369596: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121373596: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121381594: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121385596: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121393594: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121397648: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121405597: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121409608: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121417595: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121421597: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121429595: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121433604: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01121433643: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01121433701: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01121433748: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2189429412 - DLL 2189429431 = -000000019 (lead)
01121433795: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01121433831: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01121433885: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228898568324/1249228898568324.000000 (now: 1249228898368633, diff=199691) ...
01121433954: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121441596: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121445597: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121453598: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121457598: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121465597: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121469599: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121477596: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121481598: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121489597: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121493599: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121501598: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121505599: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121513597: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121517600: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121525598: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121529600: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121537598: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121541600: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121549600: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121553601: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121561599: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121565602: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121573600: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121577601: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121585600: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121589601: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121597601: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121601602: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121609601: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121613602: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121621601: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121625603: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121633606: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01121633643: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01121633699: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01121633745: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2194344769 - DLL 2194344778 = -000000009 (lead)
01121633792: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01121633828: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01121633875: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228898768324/1249228898768324.000000 (now: 1249228898568624, diff=199700) ...
01121633940: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121637606: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121645603: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121649604: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121657611: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121661604: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121669602: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121673604: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121681603: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121685605: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121693604: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121697605: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121705606: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121709606: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121717603: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121721605: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121729604: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121733606: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121741606: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121745606: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121753602: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121757605: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121765605: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121769607: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121777608: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121781607: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121789607: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121793608: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121801607: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121805609: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121813607: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121817608: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121825606: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121829609: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121833613: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01121833658: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01121833706: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01121833761: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2199260617 - DLL 2199260609 = 0000000008 (lag)
01121833800: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01121833845: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01121833884: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228898968324/1249228898968324.000000 (now: 1249228898768633, diff=199691) ...
01121837615: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121841610: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121849606: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121853607: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121861606: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121865609: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121873608: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121877610: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121885610: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121889610: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121897609: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121901611: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121909609: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121913611: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121921609: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121925612: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121933611: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121937612: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121945610: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121949612: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121957610: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121961612: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121969611: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121973613: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121981613: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121985613: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01121993611: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01121997614: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122005612: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122009614: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122017612: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122021614: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122029615: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122033702: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01122033763: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01122033810: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01122033873: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2204178820 - DLL 2204178824 = -000000004 (lead)
01122033913: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01122033957: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01122033996: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228899168324/1249228899168324.000000 (now: 1249228898968745, diff=199579) ...
01122034073: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122041614: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122045616: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122053614: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122057616: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122065614: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122069617: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122077615: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122081617: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122089615: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122093616: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122101615: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122105617: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122113616: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122117618: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122125616: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122129617: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122137616: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122141618: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122149616: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122153628: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122161617: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122165619: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122173618: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122177619: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122185617: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122189619: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122197618: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122201619: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122209618: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122213631: Debug (Watchdog.cpp)[  65] Execute: (0x8053770) watchdog 0x80536b0 still alive
01122213682: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122221623: Debug (Watchdog.cpp)[ 119] Execute: (0x80536e8) watchdog 0x80536b0 hartbeat
01122221670: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122225621: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122233624: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01122233669: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01122233715: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01122233804: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2209092558 - DLL 2209092555 = 0000000003 (lag)
01122233847: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01122233893: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01122233933: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228899368324/1249228899368324.000000 (now: 1249228899168682, diff=199642) ...
01122234009: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122237626: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122245620: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122249621: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122257620: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122261621: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122269637: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC0, addr = 0x0000FFFFF0000400, length = 1
01122269694: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01122273627: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122269677: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122273714: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01122285631: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122285726: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122297621: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122297671: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122309620: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122309669: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122321625: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122321674: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122333623: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122333672: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122345624: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122345674: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122357624: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122357672: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122369625: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122369666: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122381627: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122381674: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122393625: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122393666: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122405628: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122405681: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122417628: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122417668: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122429626: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122429667: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122433631: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01122433669: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01122433719: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01122433765: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2214007080 - DLL 2214007092 = -000000012 (lead)
01122433839: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01122433879: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01122433921: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228899568324/1249228899568324.000000 (now: 1249228899368670, diff=199654) ...
01122441629: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122441675: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122453626: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122453667: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122465628: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122465669: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122477628: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122477668: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122489627: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122489667: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122501627: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122501668: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122513629: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122513670: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122525629: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122525669: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122537629: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122537670: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122549629: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122549670: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122561631: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122561672: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122573630: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122573670: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122585630: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122585671: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122597631: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122597671: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122609632: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122609673: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122621631: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122621671: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122633638: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01122633676: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01122633724: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01122633769: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2218922617 - DLL 2218922618 = -000000001 (lead)
01122633807: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01122633843: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01122633882: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228899768324/1249228899768324.000000 (now: 1249228899568631, diff=199693) ...
01122633948: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122633989: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122645633: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122645709: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122657635: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122657677: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122669633: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122669674: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122681634: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122681674: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122693634: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122693673: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122705638: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122705683: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122717635: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122717676: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122729633: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122729675: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122741633: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122741673: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122753636: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122753677: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122765636: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122765676: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122777639: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122777680: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122789636: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122789676: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122801638: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122801679: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122813637: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122813678: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122825638: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122825678: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122833641: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01122833677: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01122833725: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01122833770: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2223838106 - DLL 2223838113 = -000000007 (lead)
01122833809: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01122833844: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01122833884: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228899968324/1249228899968324.000000 (now: 1249228899768633, diff=199691) ...
01122837644: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122837687: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122849640: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122849682: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122861639: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122861681: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122873639: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122873679: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122885640: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122885685: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122897650: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122897692: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122909640: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122909680: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122921640: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122921680: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122933640: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122933681: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122945642: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122945682: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122957641: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122957681: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122969641: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122969682: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122981642: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122981683: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01122993644: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01122993685: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123005643: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123005685: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123017643: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123017684: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123029643: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123029684: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123033654: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01123033694: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01123033741: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01123033786: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2228753945 - DLL 2228753945 = 0000000000 (lead)
01123033823: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01123033858: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01123033897: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228900168324/1249228900168324.000000 (now: 1249228899968646, diff=199678) ...
01123041648: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123041691: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123053644: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123053686: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123065645: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123065687: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123077645: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123077687: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123089646: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123089686: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123101646: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123101686: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123113646: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123113721: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123125647: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123125690: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123137647: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123137688: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123149648: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123149690: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123161647: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123161688: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123173647: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123173687: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123185649: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123185690: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123197648: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123197869: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123209655: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123209728: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123221649: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123221692: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123233659: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01123233698: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01123233748: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01123233794: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2233669590 - DLL 2233669588 = 0000000002 (lag)
01123233832: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01123233867: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01123233906: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228900368324/1249228900368324.000000 (now: 1249228900168655, diff=199669) ...
01123233975: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123234017: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123245651: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123245693: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123257650: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123257691: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123269651: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123269691: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123281668: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC0, addr = 0x0000FFFFF0000400, length = 1
01123281726: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01123281767: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123281710: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123289661: Error (configrom.cpp)[ 150] initialize: Could not parse config rom of node 0 on port 0
01123289735: Debug (devicemanager.cpp)[ 402] discover: Could not read config rom from device (node id 0). Skip device discovering for this node
01123289779: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01123289813: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01123289847: Debug (devicemanager.cpp)[ 385] discover: Probing node 1...
01123289878: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01123289912: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01123290044: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01123290868: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
01123290932: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01123293667: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123293717: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01123294459: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
01123294515: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01123297665: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123297715: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01123298462: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
01123298519: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01123301662: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01123302403: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
01123302460: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01123305665: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123305714: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01123306455: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
01123306510: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01123309664: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123313655: Error (configrom.cpp)[ 150] initialize: Could not parse config rom of node 1 on port 0
01123313698: Debug (devicemanager.cpp)[ 402] discover: Could not read config rom from device (node id 1). Skip device discovering for this node
01123313733: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01123313766: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01123313797: Debug (devicemanager.cpp)[ 385] discover: Probing node 2...
01123313828: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01123313862: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01123313893: Debug (devicemanager.cpp)[ 388] discover: Skipping local node (2)...
01123313927: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01123313962: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01123314008: Debug (PosixMutex.cpp)[  94] Lock: (DEVLST, 0x80525d8) lock
01123314078: Debug (DeviceStringParser.cpp)[ 376] show: DeviceStringParser: 0x8052778
01123314178: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01123314219: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01123314251: Debug (devicemanager.cpp)[ 560] discover: Probing node 0...
01123314282: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01123314315: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01123314383: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01123317669: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123321655: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123329652: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123333654: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123341652: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123345653: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123353651: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123357653: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123365652: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123369654: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123377653: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123381654: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123389663: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123393667: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123401657: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123405656: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123413653: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123417680: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123425654: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123429656: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123433661: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01123433698: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01123433750: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01123433797: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2238585111 - DLL 2238585120 = -000000009 (lead)
01123433836: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01123433871: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01123433911: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228900568324/1249228900568324.000000 (now: 1249228900368660, diff=199664) ...
01123437661: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123441656: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123449654: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123453657: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123461654: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123465657: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123473655: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123477657: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123485655: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123489657: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123497656: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123501658: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123509739: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123513662: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123521657: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123525659: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123533657: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123537659: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123545657: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123549659: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123557658: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123561659: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123569657: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123573659: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123581658: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123585660: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123593658: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123597661: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123605659: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123609661: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123617657: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123621660: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123629660: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123633668: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01123633704: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01123633754: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01123633800: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2243500642 - DLL 2243500653 = -000000011 (lead)
01123633839: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01123633875: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01123633914: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228900768324/1249228900768324.000000 (now: 1249228900568663, diff=199661) ...
01123633982: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123641673: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123645663: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123653660: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123657662: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123665660: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123669663: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123677661: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123681663: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123689661: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123693663: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123701690: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123705664: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123713662: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123717664: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123725662: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123729665: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123737663: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123741664: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123749663: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123753665: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123761664: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123765665: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123773664: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123777669: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123785664: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123789665: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123797665: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123801667: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123809664: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123813667: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123821666: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123825668: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123833671: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01123833709: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01123833789: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01123833835: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2248416965 - DLL 2248416987 = -000000022 (lead)
01123833875: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01123833911: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01123833951: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228900968324/1249228900968324.000000 (now: 1249228900768699, diff=199625) ...
01123834018: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123837674: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123845667: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123849668: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123857666: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123861668: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123869666: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123873668: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123881667: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123885669: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123893668: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123897670: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123905668: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123909670: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123917668: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123921670: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123929668: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123933670: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123941669: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123945671: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123953669: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123957671: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123965670: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123969671: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123977670: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123981672: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01123989671: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01123993673: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124001673: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124005672: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124013671: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124017673: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124025671: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124029673: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124033804: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01124033866: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01124033920: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01124033969: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2253335702 - DLL 2253335691 = 0000000011 (lag)
01124034008: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01124034043: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01124034118: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228901168324/1249228901168324.000000 (now: 1249228900968867, diff=199457) ...
01124037683: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124041676: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124049672: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124053675: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124061670: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124065672: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124073673: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124077675: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124085673: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124089674: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124097673: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124101675: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124109673: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124113676: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124121674: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124125676: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124133674: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124137686: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124145675: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124149676: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124157675: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124161677: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124169675: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124173677: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124181676: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124185678: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124193676: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124197678: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124205677: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124209678: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124217677: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124221683: Debug (Watchdog.cpp)[ 119] Execute: (0x80536e8) watchdog 0x80536b0 hartbeat
01124221730: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124229678: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124233683: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01124233720: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01124233766: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01124233811: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2258247269 - DLL 2258247253 = 0000000016 (lag)
01124233849: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01124233885: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01124233925: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228901368324/1249228901368324.000000 (now: 1249228901168674, diff=199650) ...
01124233989: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124241679: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124245680: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124253679: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124257680: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124265678: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124269681: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124277681: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124281680: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124289679: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124293681: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124301679: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124305681: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124313679: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124317681: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124321699: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC0, addr = 0x0000FFFFF0000400, length = 1
01124321739: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01124325687: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01124326536: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124329692: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124337682: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124341683: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124349681: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124353683: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124361681: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124365683: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124373683: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124377684: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124385692: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124389684: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124397735: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124401686: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124409682: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124413685: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124421684: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124425685: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124433692: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01124433733: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01124433787: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01124433832: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2263163245 - DLL 2263163236 = 0000000009 (lag)
01124433872: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01124433907: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01124433948: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228901568324/1249228901568324.000000 (now: 1249228901368694, diff=199630) ...
01124434015: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124437689: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124445683: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124449686: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124457684: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124461686: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124469687: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124473686: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124481684: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124485686: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124493683: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124497685: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124505686: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124509687: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124517686: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124521687: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124529686: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124533688: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124541686: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124545688: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124553687: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124557689: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124565688: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124569689: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124577687: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124581689: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124589687: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124593690: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124601688: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124605690: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124613689: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124617690: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124625688: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124629691: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124633703: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01124633738: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01124633787: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01124633832: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2268078687 - DLL 2268078678 = 0000000009 (lag)
01124633869: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01124633903: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01124633942: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228901768324/1249228901768324.000000 (now: 1249228901568689, diff=199635) ...
01124637694: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124641692: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124649689: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124653691: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124661691: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124665692: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124673690: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124677692: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124685691: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124689692: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124697690: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124701724: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124709693: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124713693: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124721692: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124725694: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124733691: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124737693: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124745692: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124749694: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124757693: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124761694: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124769693: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124773695: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124781693: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124785695: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124793693: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124797696: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124805694: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124809696: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124817694: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124821696: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124829694: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124833701: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01124833736: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01124833784: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01124833832: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2272994126 - DLL 2272994129 = -000000003 (lead)
01124833869: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01124833902: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01124833943: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228901968324/1249228901968324.000000 (now: 1249228901768689, diff=199635) ...
01124834009: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124841697: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124845698: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124853697: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124857698: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124865696: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124869698: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124877696: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124881708: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124889697: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124893699: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124901698: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124905699: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124913697: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124917699: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124925698: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124929699: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124937699: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124941701: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124949699: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124953700: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124961698: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124965700: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124973699: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124977701: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124985700: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01124989701: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01124997700: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125001703: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125009700: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125013702: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125021700: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125025702: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125033704: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01125033740: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01125033789: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01125033834: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2277909646 - DLL 2277909642 = 0000000004 (lag)
01125033871: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01125033904: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01125033943: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228902168324/1249228902168324.000000 (now: 1249228901968690, diff=199634) ...
01125034006: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125037706: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125045700: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125049701: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125057701: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125061704: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125069703: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125073704: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125081702: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125085704: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125093703: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125097704: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125105703: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125109705: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125117703: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125121705: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125129713: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125133705: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125141705: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125145706: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125153705: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125157706: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125165705: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125169706: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125177705: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125181707: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125189706: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125193707: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125201706: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125205707: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125213705: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125217707: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125225706: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125229708: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125233710: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01125233745: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01125233795: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01125233841: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2282825271 - DLL 2282825274 = -000000003 (lead)
01125233879: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01125233913: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01125233954: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228902368324/1249228902368324.000000 (now: 1249228902168700, diff=199624) ...
01125237715: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125241709: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125249708: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125253709: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125261707: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125265709: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125273708: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125277712: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125285710: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125289710: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125297709: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125301710: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125309709: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125313711: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125321709: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125325711: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125333727: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC0, addr = 0x0000FFFFF0000400, length = 1
01125333768: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01125333807: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125337714: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125337758: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01125345718: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125349713: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125357710: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125361712: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125369710: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125373712: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125381713: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125385715: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125393711: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125397766: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125405712: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125409713: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125417712: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125421714: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125429712: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125433721: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01125433757: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01125433807: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01125433854: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2287741034 - DLL 2287741035 = -000000001 (lead)
01125433891: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01125433924: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01125433964: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228902568324/1249228902568324.000000 (now: 1249228902368711, diff=199613) ...
01125434032: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125441742: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125445715: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125453713: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125457715: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125465713: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125469715: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125477713: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125481718: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125489714: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125493716: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125501714: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125505717: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125513715: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125517716: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125525715: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125529719: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125537716: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125541718: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125549716: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125553718: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125561716: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125565718: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125573717: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125577720: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125585717: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125589718: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125597717: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125601719: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125609717: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125613721: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125621718: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125625732: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125633724: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01125633759: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01125633808: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01125633854: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2292656478 - DLL 2292656484 = -000000006 (lead)
01125633891: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01125633924: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01125633964: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228902768324/1249228902768324.000000 (now: 1249228902568711, diff=199613) ...
01125634030: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125637725: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125645718: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125649720: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125657719: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125661721: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125669719: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125673723: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125681720: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125685722: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125693720: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125697729: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125705723: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125709723: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125717721: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125721725: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125729721: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125733723: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125741721: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125745723: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125753722: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125757724: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125765723: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125769725: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125777725: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125781725: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125789723: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125793725: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125801723: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125805725: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125813723: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125817724: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125825722: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125829724: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125833729: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01125833765: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01125833849: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01125833898: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2297573008 - DLL 2297573003 = 0000000005 (lag)
01125833936: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01125833970: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01125834009: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228902968324/1249228902968324.000000 (now: 1249228902768756, diff=199568) ...
01125837732: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125841728: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125849726: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125853727: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125861725: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125865728: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125873735: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125877727: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125885725: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125889728: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125897726: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125901728: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125909726: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125913730: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125921724: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125925727: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125933727: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125937729: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125945727: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125949728: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125957728: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125961731: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125969728: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125973731: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125981729: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125985730: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01125993729: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01125997731: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126005729: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126009732: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126017729: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126021731: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126029730: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126033811: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01126033862: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01126033912: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01126033958: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2302489944 - DLL 2302489940 = 0000000004 (lag)
01126033999: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01126034033: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01126034076: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228903168324/1249228903168324.000000 (now: 1249228902968823, diff=199501) ...
01126034180: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126041733: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126045732: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126053731: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126057734: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126065731: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126069734: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126077731: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126081733: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126089732: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126093734: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126101732: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126105736: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126113733: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126117734: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126125733: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126129735: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126137733: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126141735: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126149734: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126153736: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126161734: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126165736: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126173734: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126177736: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126185735: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126189736: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126197735: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126201738: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126209735: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126213743: Debug (Watchdog.cpp)[  65] Execute: (0x8053770) watchdog 0x80536b0 still alive
01126213790: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126221736: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126225741: Debug (Watchdog.cpp)[ 119] Execute: (0x80536e8) watchdog 0x80536b0 hartbeat
01126225786: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126233740: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01126233777: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01126233825: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01126233870: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2307403235 - DLL 2307403226 = 0000000009 (lag)
01126233907: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01126233940: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01126233980: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228903368324/1249228903368324.000000 (now: 1249228903168727, diff=199597) ...
01126234046: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126237742: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126245737: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126249743: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126257736: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126261738: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126269737: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126273739: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126281737: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126285739: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126293738: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126297740: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126305737: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126309740: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126317738: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126321740: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126329738: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126333741: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126341739: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126345759: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC0, addr = 0x0000FFFFF0000400, length = 1
01126345815: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01126345798: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126349776: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01126353755: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126361742: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126365741: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126373739: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126377740: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126385740: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126389742: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126397794: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126401745: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126409741: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126413742: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126421741: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126425743: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126433746: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01126433783: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01126433833: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01126433879: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2312318900 - DLL 2312318898 = 0000000002 (lag)
01126433916: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01126433949: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01126433989: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228903568324/1249228903568324.000000 (now: 1249228903368736, diff=199588) ...
01126434056: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126437748: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126445745: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126449744: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126457745: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126461745: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126469744: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126473745: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126481743: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126485745: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126493745: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126497745: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126505744: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126509746: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126517744: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126521746: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126529745: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126533746: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126541746: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126545746: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126553745: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126557747: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126565745: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126569748: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126577746: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126581748: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126589747: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126593748: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126601746: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126605748: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126613747: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126617759: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126625747: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126629749: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126633752: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01126633788: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01126633838: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01126633883: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2317234450 - DLL 2317234441 = 0000000009 (lag)
01126633920: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01126633954: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01126633996: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228903768324/1249228903768324.000000 (now: 1249228903568743, diff=199581) ...
01126637756: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126641750: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126649748: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126653750: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126661749: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126665751: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126673749: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126677750: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126685750: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126689751: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126697750: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126701784: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126709750: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126713752: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126721750: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126725752: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126733752: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126737752: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126745752: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126749752: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126757750: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126761753: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126769752: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126773753: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126781753: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126785754: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126793752: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126797752: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126805750: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126809752: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126817754: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126821755: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126829755: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126833759: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01126833795: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01126833842: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01126833887: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2322150022 - DLL 2322150026 = -000000004 (lead)
01126833924: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01126833957: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01126833998: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228903968324/1249228903968324.000000 (now: 1249228903768745, diff=199579) ...
01126834065: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126841755: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126845755: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126853754: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126857756: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126865765: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126869756: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126877757: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126881757: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126889755: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126893757: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126901755: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126905757: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126913754: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126917756: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126925755: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126929759: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126937757: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126941759: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126949757: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126953759: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126961758: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126965759: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126973758: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126977759: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126985758: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01126989760: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01126997758: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127001762: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127009759: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127013760: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127021760: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127025761: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127033765: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01127033802: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01127033850: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01127033896: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2327065680 - DLL 2327065678 = 0000000002 (lag)
01127033932: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01127033967: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01127034006: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228904168324/1249228904168324.000000 (now: 1249228903968753, diff=199571) ...
01127034071: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127037765: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127045761: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127049762: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127057760: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127061761: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127069763: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127073763: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127081761: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127085763: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127093762: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127097763: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127105761: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127109763: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127117764: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127121764: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127129762: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127133764: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127141762: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127145764: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127153763: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127157765: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127165765: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127169765: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127177764: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127181766: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127189764: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127193766: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127201764: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127205766: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127213765: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127217766: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127225766: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127229767: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127233770: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01127233804: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01127233852: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01127233897: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2331981163 - DLL 2331981163 = 0000000000 (lead)
01127233934: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01127233967: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01127234008: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228904368324/1249228904368324.000000 (now: 1249228904168755, diff=199569) ...
01127237772: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127241768: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127249764: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127253766: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127261767: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127265767: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127273766: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127277770: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127285766: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127289768: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127297767: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127301768: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127309770: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127313769: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127321767: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127325769: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127333768: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127337770: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127345766: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127349768: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127357785: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC0, addr = 0x0000FFFFF0000400, length = 1
01127357841: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01127357824: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127361820: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01127362614: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127373774: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127373819: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127385772: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127385817: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127397820: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127397874: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127409774: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127409815: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127421772: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127421813: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127433778: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01127433814: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01127433863: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01127433910: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2336896931 - DLL 2336896921 = 0000000010 (lag)
01127433947: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01127433981: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01127434020: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228904568324/1249228904568324.000000 (now: 1249228904368767, diff=199557) ...
01127434089: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127434130: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127445773: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127445816: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127457774: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127457825: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127469776: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127469823: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127481774: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127481815: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127493775: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127493815: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127505776: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127505816: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127517775: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127517815: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127529775: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127529816: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127541776: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127541816: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127553777: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127553817: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127565776: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127565817: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127577777: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127577817: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127589777: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127589817: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127601778: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127601819: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127613778: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127613852: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127625780: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127625822: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127633781: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01127633815: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01127633867: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01127633913: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2341812451 - DLL 2341812439 = 0000000012 (lag)
01127633951: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01127633985: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01127634024: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228904768324/1249228904768324.000000 (now: 1249228904568771, diff=199553) ...
01127637786: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127637830: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127649781: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127649822: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127661779: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127661819: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127673780: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127673819: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127685780: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127685820: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127697781: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127697822: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127709783: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127709829: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127721781: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127721821: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127733781: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127733822: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127745783: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127745823: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127757782: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127757822: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127769782: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127769822: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127781783: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127781823: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127793783: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127793823: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127805782: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127805821: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127817784: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127817824: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127829784: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127829824: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127833789: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01127833824: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01127833904: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01127833955: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2346728938 - DLL 2346728952 = -000000014 (lead)
01127833992: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01127834026: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01127834065: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228904968324/1249228904968324.000000 (now: 1249228904768812, diff=199512) ...
01127841788: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127841834: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127853784: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127853825: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127865786: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127865828: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127877785: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127877826: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127889787: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127889827: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127901786: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127901826: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127913786: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127913827: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127925787: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127925827: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127937788: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127937828: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127949787: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127949829: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127961788: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127961828: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127973788: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127973829: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127985790: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127985829: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01127997789: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01127997830: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128009789: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128009833: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128021789: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128021829: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128033866: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01128033915: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01128033968: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01128034016: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2351645891 - DLL 2351645889 = 0000000002 (lag)
01128034054: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01128034087: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01128034129: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228905168324/1249228905168324.000000 (now: 1249228904968876, diff=199448) ...
01128034228: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128034273: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128045791: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128045835: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128057791: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128057832: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128069792: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128069834: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128081793: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128081835: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128093792: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128093833: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128105803: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128105843: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128117792: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128117833: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128129794: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128129835: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128141794: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128141834: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128153793: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128153833: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128165794: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128165836: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128177795: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128177836: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128189795: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128189836: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128201795: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128202013: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128213799: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128213879: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128225797: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128225840: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128229798: Debug (Watchdog.cpp)[ 119] Execute: (0x80536e8) watchdog 0x80536b0 hartbeat
01128233797: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01128233833: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01128233885: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01128233932: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2356559271 - DLL 2356559271 = 0000000000 (lead)
01128233969: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01128234002: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01128234043: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228905368324/1249228905368324.000000 (now: 1249228905168790, diff=199534) ...
01128237802: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128237847: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128249797: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128249839: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128261798: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128261846: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128273799: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128273840: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128285797: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128285838: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128297798: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128297839: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128309798: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128309839: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128321799: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128321841: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128333799: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128333840: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128345799: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128345840: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128357800: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128357842: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128369819: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC0, addr = 0x0000FFFFF0000400, length = 1
01128369861: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01128369904: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128369944: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128377801: Error (configrom.cpp)[ 150] initialize: Could not parse config rom of node 0 on port 0
01128377844: Debug (devicemanager.cpp)[ 577] discover: Could not read config rom from device (node id 0). Skip device discovering for this node
01128377881: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01128377914: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01128377945: Debug (devicemanager.cpp)[ 560] discover: Probing node 1...
01128377975: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01128378006: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01128378072: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01128378919: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
01128378982: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01128381815: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01128382560: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
01128382616: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01128382662: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128382707: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128385812: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01128386396: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
01128386451: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01128389809: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01128390311: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
01128390366: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01128393812: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01128394374: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
01128394463: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01128394516: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01128394562: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01128401803: Error (configrom.cpp)[ 150] initialize: Could not parse config rom of node 1 on port 0
01128401856: Debug (devicemanager.cpp)[ 577] discover: Could not read config rom from device (node id 1). Skip device discovering for this node
01128401893: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01128401927: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01128401958: Debug (devicemanager.cpp)[ 560] discover: Probing node 2...
01128401989: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01128402021: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01128402052: Debug (devicemanager.cpp)[ 563] discover: Skipping local node (2)...
01128402084: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01128402117: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01128402150: Debug (devicemanager.cpp)[ 665] discover: Discovery finished...
01128402195: Debug (devicemanager.cpp)[1170] showDeviceInfo: ===== Device Manager =====
01128402240: Debug (Element.cpp)[ 121] show: Element DeviceManager
01128402277: Debug (devicemanager.cpp)[1178] showDeviceInfo: --- IEEE1394 Service  0 ---
01128402322: Debug (ieee1394service.cpp)[1528] show: Port:  0
01128402358: Debug (ieee1394service.cpp)[1529] show:  Name: ohci1394
01128402388: Debug (ieee1394service.cpp)[1531] show:  CycleTimerHelper: 0x8053520, IsoManager: 0x80534e0, WatchDog: 0x80536b0
01128402421: Debug (ieee1394service.cpp)[1536] show:  Time: 02360697822 (096s 0456cy 0990ticks)
Iso handler info:
Dumping IsoHandlerManager Stream handler information...
 State: 2
01128402543: Debug (PosixMutex.cpp)[ 180] Unlock: (DEVLST, 0x80525d8) unlock
01128402623: Debug (Configuration.cpp)[ 138] save: Not saving temporary config file: temporary
01128402659: Debug (Configuration.cpp)[ 135] save: Not saving readonly config file: /usr/local/share/libffado/configuration
01128402691: Debug (PosixMutex.cpp)[  94] Lock: (DEVBR, 0x8052618) lock
01128402723: Debug (PosixMutex.cpp)[  94] Lock: (DEVLST, 0x80525d8) lock
01128402754: Debug (PosixMutex.cpp)[ 180] Unlock: (DEVLST, 0x80525d8) unlock
01128402891: Debug (PosixMutex.cpp)[ 180] Unlock: (DEVBR, 0x8052618) unlock
01128402957: Debug (IsoHandlerManager.cpp)[1068] stopHandlers: enter...
01128402996: Debug (IsoHandlerManager.cpp)[ 936] pruneHandlers: enter...
01128403057: Debug (PosixThread.cpp)[ 190] Stop: (ISOXMT) Stop 0x80560c0 (thread: 0xb3b76b90)
01128403093: Debug (PosixMutex.cpp)[  94] Lock: (ISOXMT, 0x80560e8) lock
01128405816: Debug (PosixThread.cpp)[  90] ThreadHandler: (ISOXMT) ThreadHandler: exit 0x80560c0
01128405900: Debug (PosixMutex.cpp)[ 180] Unlock: (ISOXMT, 0x80560e8) unlock
01128405942: Debug (PosixThread.cpp)[ 197] Stop: (ISOXMT) Stopped 0x80560c0 (thread: (nil))
01128405991: Debug (PosixThread.cpp)[ 190] Stop: (ISORCV) Stop 0x8056230 (thread: 0xb3375b90)
01128406026: Debug (PosixMutex.cpp)[  94] Lock: (ISORCV, 0x8056258) lock
01128406064: Debug (PosixThread.cpp)[  90] ThreadHandler: (ISORCV) ThreadHandler: exit 0x8056230
01128406115: Debug (PosixMutex.cpp)[ 180] Unlock: (ISORCV, 0x8056258) unlock
01128406151: Debug (PosixThread.cpp)[ 197] Stop: (ISORCV) Stopped 0x8056230 (thread: (nil))
01128406200: Debug (PosixThread.cpp)[ 190] Stop: (CTRHLP) Stop 0x8055e70 (thread: 0xb4377b90)
01128406237: Debug (PosixMutex.cpp)[  94] Lock: (CTRHLP, 0x8055e98) lock
01128433805: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01128433844: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01128433895: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01128433940: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2361474921 - DLL 2361474908 = 0000000013 (lag)
01128433978: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01128434045: Debug (PosixThread.cpp)[  90] ThreadHandler: (CTRHLP) ThreadHandler: exit 0x8055e70
01128434110: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRHLP, 0x8055e98) unlock
01128434145: Debug (PosixThread.cpp)[ 197] Stop: (CTRHLP) Stopped 0x8055e70 (thread: (nil))
01128434189: Debug (ieee1394service.cpp)[1232] remBusResetHandler: Removing busreset handler (0x8055f58)
01128434225: Debug (ieee1394service.cpp)[1239] remBusResetHandler:  found
01128434306: Debug (PosixThread.cpp)[ 190] Stop: (BUSRST) Stop 0x8055ad8 (thread: 0xb5b7ab90)
01128434345: Debug (PosixMutex.cpp)[  94] Lock: (BUSRST, 0x8055b00) lock
01128437808: Debug (PosixThread.cpp)[  90] ThreadHandler: (BUSRST) ThreadHandler: exit 0x8055ad8
01128437867: Debug (PosixMutex.cpp)[ 180] Unlock: (BUSRST, 0x8055b00) unlock
01128437901: Debug (PosixThread.cpp)[ 197] Stop: (BUSRST) Stopped 0x8055ad8 (thread: (nil))
01128437953: Debug (PosixThread.cpp)[ 190] Stop: (ARMSTD) Stop 0x8055b60 (thread: 0xb5379b90)
01128437988: Debug (PosixMutex.cpp)[  94] Lock: (ARMSTD, 0x8055b88) lock
01128441807: Debug (PosixThread.cpp)[  90] ThreadHandler: (ARMSTD) ThreadHandler: exit 0x8055b60
01128441921: Debug (PosixMutex.cpp)[ 180] Unlock: (ARMSTD, 0x8055b88) unlock
01128441967: Debug (PosixThread.cpp)[ 197] Stop: (ARMSTD) Stopped 0x8055b60 (thread: (nil))
01128442024: Debug (PosixThread.cpp)[ 190] Stop: (ARMRT) Stop 0x8055be8 (thread: 0xb4b78b90)
01128442060: Debug (PosixMutex.cpp)[  94] Lock: (ARMRT, 0x8055c10) lock
01128445809: Debug (PosixThread.cpp)[  90] ThreadHandler: (ARMRT) ThreadHandler: exit 0x8055be8
01128445887: Debug (PosixMutex.cpp)[ 180] Unlock: (ARMRT, 0x8055c10) unlock
01128445927: Debug (PosixThread.cpp)[ 197] Stop: (ARMRT) Stopped 0x8055be8 (thread: (nil))
01128445988: Debug (PosixThread.cpp)[ 174] Kill: (WDGCHK) Kill 0x80537a8 (thread: 0xb637bb90)
01128446250: Debug (PosixMutex.cpp)[  94] Lock: (WDGCHK, 0x80537d0) lock
01128446335: Debug (PosixMutex.cpp)[ 180] Unlock: (WDGCHK, 0x80537d0) unlock
01128446373: Debug (PosixThread.cpp)[ 180] Kill: (WDGCHK) Killed 0x80537a8 (thread: 0xb637bb90)
01128446410: Debug (PosixThread.cpp)[ 174] Kill: (WDGHBT) Kill 0x8053720 (thread: 0xb6b7cb90)
01128446525: Debug (PosixMutex.cpp)[  94] Lock: (WDGHBT, 0x8053748) lock
01128446586: Debug (PosixMutex.cpp)[ 180] Unlock: (WDGHBT, 0x8053748) unlock
01128446624: Debug (PosixThread.cpp)[ 180] Kill: (WDGHBT) Killed 0x8053720 (thread: 0xb6b7cb90)
01128446896: Debug (test-ffado.cpp)[ 190] exitfunction: Debug output flushed...
no message buffer overruns

------=_Part_105409_294723580.1249233090825
Content-Type: text/plain; name=test02.txt
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename=test02.txt

Audio -- PCILynx -- OHCI (on the same host / no module for PCILynx)

Plug tests # ./ffado-test ListDevices
-----------------------------------------------
FFADO test and diagnostic utility
Part of the FFADO project -- www.ffado.org
Version: 2.999.0-1602M
(C) 2008, Daniel Wagner, Pieter Palmers
This program comes with ABSOLUTELY NO WARRANTY.
-----------------------------------------------

=== 1394 PORT 0 ===
  Node id  GUID                  VendorId     ModelId   Vendor - Model
03447281569: Error (configrom.cpp)[ 150] initialize: Could not parse config rom of node 0 on port 0
no message buffer overruns



Plug tests # ./ffado-test Discover
-----------------------------------------------
FFADO test and diagnostic utility
Part of the FFADO project -- www.ffado.org
Version: 2.999.0-1602M
(C) 2008, Daniel Wagner, Pieter Palmers
This program comes with ABSOLUTELY NO WARRANTY.
-----------------------------------------------

03384812515: Debug (devicemanager.cpp)[ 358] discover: Starting discovery...
03389875517: Error (configrom.cpp)[ 150] initialize: Could not parse config rom of node 0 on port 0
03389875786: Debug (devicemanager.cpp)[ 402] discover: Could not read config rom from device (node id 0). Skip device discovering for this node
03389899520: Error (configrom.cpp)[ 150] initialize: Could not parse config rom of node 1 on port 0
03389899742: Debug (devicemanager.cpp)[ 402] discover: Could not read config rom from device (node id 1). Skip device discovering for this node
03394963693: Error (configrom.cpp)[ 150] initialize: Could not parse config rom of node 0 on port 0
03394963931: Debug (devicemanager.cpp)[ 577] discover: Could not read config rom from device (node id 0). Skip device discovering for this node
03394987701: Error (configrom.cpp)[ 150] initialize: Could not parse config rom of node 1 on port 0
03394987922: Debug (devicemanager.cpp)[ 577] discover: Could not read config rom from device (node id 1). Skip device discovering for this node
03394988071: Debug (devicemanager.cpp)[ 665] discover: Discovery finished...
03394988223: Debug (devicemanager.cpp)[1170] showDeviceInfo: ===== Device Manager =====
03394988427: Debug (Element.cpp)[ 121] show: Element DeviceManager
03394988617: Debug (devicemanager.cpp)[1178] showDeviceInfo: --- IEEE1394 Service  0 ---
Iso handler info:
Dumping IsoHandlerManager Stream handler information...
 State: 2
no message buffer overruns


Plug test # ./ffado-test --verbose=8
-----------------------------------------------
FFADO test and diagnostic utility
Part of the FFADO project -- www.ffado.org
Version: 2.999.0-1602M
(C) 2008, Daniel Wagner, Pieter Palmers
This program comes with ABSOLUTELY NO WARRANTY.
-----------------------------------------------

48970: Debug (Configuration.cpp)[  63] openFile: Could not open file: ~/.ffado/configuration
01389151480: Debug (devicemanager.cpp)[ 194] initialize: Found 1 firewire adapters (ports)
01389151717: Debug (IsoHandlerManager.cpp)[1131] setVerboseLevel: Setting verbose level to 8...
01389151797: Debug (ieee1394service.cpp)[1513] setVerboseLevel: Setting verbose level to 8...
01389151901: Debug (ieee1394service.cpp)[ 422] setThreadParameters: Switching IsoManager to (rt=0, prio=1)
01389151960: Debug (IsoHandlerManager.cpp)[ 528] setThreadParameters: (0x80534e0) switch to: (rt=0, prio=1)...
01389152084: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase
01389152192: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase
01389152237: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase' not found
01389152331: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase_xmit
01389152417: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase_xmit
01389152469: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase_xmit' not found
01389152551: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase_recv
01389152649: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase_recv
01389152690: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase_recv' not found
01389152735: Debug (ieee1394service.cpp)[ 428] setThreadParameters: Switching CycleTimerHelper to (rt=0, prio=1)
01389152779: Debug (CycleTimerHelper.cpp)[ 231] setThreadParameters: (0x8053520) switch to: (rt=0, prio=1)...
01389152893: Debug (Watchdog.cpp)[ 200] start: (0x80536b0) Starting watchdog...
01389152940: Debug (Watchdog.cpp)[ 201] start: Create hartbeat task/thread for 0x80536b0...
01389153016: Debug (Watchdog.cpp)[ 215] start:  hartbeat task: 0x80536e8, thread 0x8053720...
01389153054: Debug (Watchdog.cpp)[ 217] start: Create check task/thread for 0x80536b0...
01389153103: Debug (Watchdog.cpp)[ 231] start:  check task: 0x8053770, thread 0x80537a8...
01389153146: Debug (PosixMutex.cpp)[  94] Lock: (WDGHBT, 0x8053748) lock
01389153270: Debug (PosixMutex.cpp)[  94] Lock: (WDGHBT, 0x8053748) lock
01389153322: Debug (PosixMutex.cpp)[ 180] Unlock: (WDGHBT, 0x8053748) unlock
01389153370: Debug (PosixMutex.cpp)[  94] Lock: (WDGCHK, 0x80537d0) lock
01389153511: Debug (PosixMutex.cpp)[  94] Lock: (WDGCHK, 0x80537d0) lock
01389153565: Debug (PosixMutex.cpp)[ 180] Unlock: (WDGCHK, 0x80537d0) unlock
01389153604: Debug (Watchdog.cpp)[ 249] start: (0x80536b0) Watchdog running...
01389153878: Debug (PosixMutex.cpp)[  94] Lock: (BUSRST, 0x8055b00) lock
01389153997: Debug (PosixMutex.cpp)[  94] Lock: (BUSRST, 0x8055b00) lock
01389154058: Debug (PosixMutex.cpp)[ 180] Unlock: (BUSRST, 0x8055b00) unlock
01389154095: Debug (PosixMutex.cpp)[  94] Lock: (ARMSTD, 0x8055b88) lock
01389154200: Debug (PosixMutex.cpp)[  94] Lock: (ARMSTD, 0x8055b88) lock
01389154244: Debug (PosixMutex.cpp)[ 180] Unlock: (ARMSTD, 0x8055b88) unlock
01389154289: Debug (PosixMutex.cpp)[  94] Lock: (ARMRT, 0x8055c10) lock
01389154388: Debug (PosixMutex.cpp)[  94] Lock: (ARMRT, 0x8055c10) lock
01389154441: Debug (PosixMutex.cpp)[ 180] Unlock: (ARMRT, 0x8055c10) unlock
01389154573: Debug (ieee1394service.cpp)[ 331] initialize: This system supports the raw1394_read_cycle_timer call, using it.
01389153647: Debug (PosixMutex.cpp)[ 180] Unlock: (WDGCHK, 0x80537d0) unlock
01389154134: Debug (PosixMutex.cpp)[ 180] Unlock: (BUSRST, 0x8055b00) unlock
01389153423: Debug (PosixMutex.cpp)[ 180] Unlock: (WDGHBT, 0x8053748) unlock
01389155070: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.min_split_timeout_usecs
01389155207: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.min_split_timeout_usecs
01389155257: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.min_split_timeout_usecs' not found
01389155311: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01389155358: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01389155407: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01389155442: Debug (ieee1394service.cpp)[ 965] getSplitTimeoutUsecs: reading SPLIT_TIMEOUT on node 0x2...
01389156609: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC2, addr = 0x0000FFFFF0000018, length = 1
    0: 01000000 
01389156768: Debug (ieee1394service.cpp)[ 972] getSplitTimeoutUsecs:  READ HI: 0x01000000
01389157822: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC2, addr = 0x0000FFFFF000001C, length = 1
    0: 00000000 
01389157969: Debug (ieee1394service.cpp)[ 979] getSplitTimeoutUsecs:  READ LO: 0x00000000
01389158015: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01389158052: Debug (ieee1394service.cpp)[ 372] initialize: Minimum SPLIT_TIMEOUT: 1000000. Current: 1000000
01389158100: Debug (CycleTimerHelper.cpp)[ 116] Start: Start 0x8053520...
01389158147: Debug (CycleTimerHelper.cpp)[ 149] initValues: (0x8053520) Init values...
01389158195: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01389158227: Debug (CycleTimerHelper.cpp)[ 156] initValues: Read CTR...
01389158278: Debug (CycleTimerHelper.cpp)[ 167] initValues:  read : CTR:  3762693057, local:  1249227566100404
01389158314: Debug (CycleTimerHelper.cpp)[ 173] initValues:   ctr   : 0xE04623C1  2755959745 (112s 1122cy 0961ticks)
01389158356: Debug (CycleTimerHelper.cpp)[ 179] initValues: requesting DLL re-init...
01389154325: Debug (PosixMutex.cpp)[ 180] Unlock: (ARMSTD, 0x8055b88) unlock
01389154631: Debug (PosixMutex.cpp)[ 180] Unlock: (ARMRT, 0x8055c10) unlock
01389162712: Debug (CycleTimerHelper.cpp)[ 308] initDLL:  (0x8053520) First run
01389162773: Debug (CycleTimerHelper.cpp)[ 310] initDLL:   DLL bandwidth: 0.500000 Hz (rel: 0.100000)
01389162837: Debug (CycleTimerHelper.cpp)[ 313] initDLL:   usecs/update: 200000, ticks/update: 4915200, m_dll_e2: 4915200.000000
01389162889: Debug (CycleTimerHelper.cpp)[ 316] initDLL:   usecs current: 1249227566104820.000000, next: 1249227566304820.000000
01389162937: Debug (CycleTimerHelper.cpp)[ 319] initDLL:   ticks current: 2756068283.000000, next: 2760983483.000000
01389162988: Debug (CycleTimerHelper.cpp)[ 188] initValues: ready...
01389163019: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01389163081: Debug (Watchdog.cpp)[ 281] registerThread: (0x80536b0) Adding thread 0x8055e70
01389163181: Debug (PosixMutex.cpp)[  94] Lock: (CTRHLP, 0x8055e98) lock
01389163301: Debug (PosixMutex.cpp)[  94] Lock: (CTRHLP, 0x8055e98) lock
01389163353: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRHLP, 0x8055e98) unlock
01389163403: Debug (IsoHandlerManager.cpp)[1131] setVerboseLevel: Setting verbose level to 8...
01389163461: Debug (IsoHandlerManager.cpp)[ 569] init: Initializing ISO manager 0x80534e0...
01389163580: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase
01389163676: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase
01389163732: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase' not found
01389163816: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase_xmit
01389163915: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase_xmit
01389163997: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase_xmit' not found
01389164095: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase_recv
01389164186: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase_recv
01389164239: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase_recv' not found
01389164328: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.isotask_activity_timeout_usecs
01389164429: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.isotask_activity_timeout_usecs
01389164472: Debug (Configuration.cpp)[ 268] getValueForSetting: path 'ieee1394.isomanager.isotask_activity_timeout_usecs' not found
01389164532: Debug (IsoHandlerManager.cpp)[ 590] init: Create iso thread for 0x80534e0 transmit...
01389164575: Debug (IsoHandlerManager.cpp)[ 445] setVerboseLevel: Setting verbose level to 8...
01389164627: Debug (Thread.h)[ 124] setVerboseLevel: (ISOXMT) Setting verbose level to 8...
01389164663: Debug (IsoHandlerManager.cpp)[ 609] init: Create iso thread for 0x80534e0 receive...
01389164704: Debug (IsoHandlerManager.cpp)[ 445] setVerboseLevel: Setting verbose level to 8...
01389164749: Debug (Thread.h)[ 124] setVerboseLevel: (ISORCV) Setting verbose level to 8...
01389164792: Debug (Watchdog.cpp)[ 281] registerThread: (0x80536b0) Adding thread 0x80560c0
01389164847: Debug (Watchdog.cpp)[ 281] registerThread: (0x80536b0) Adding thread 0x8056230
01389164899: Debug (PosixThread.cpp)[ 157] Start: (ISOXMT) Create non RT thread 0x80560c0
01389164936: Debug (PosixMutex.cpp)[  94] Lock: (ISOXMT, 0x80560e8) lock
01389165043: Debug (PosixMutex.cpp)[  94] Lock: (ISOXMT, 0x80560e8) lock
01389165094: Debug (PosixMutex.cpp)[ 180] Unlock: (ISOXMT, 0x80560e8) unlock
01389165139: Debug (PosixThread.cpp)[ 157] Start: (ISORCV) Create non RT thread 0x8056230
01389165199: Debug (PosixMutex.cpp)[  94] Lock: (ISORCV, 0x8056258) lock
01389165294: Debug (PosixMutex.cpp)[  94] Lock: (ISORCV, 0x8056258) lock
01389165343: Debug (PosixMutex.cpp)[ 180] Unlock: (ISORCV, 0x8056258) unlock
01389165391: Debug (ieee1394service.cpp)[ 422] setThreadParameters: Switching IsoManager to (rt=0, prio=1)
01389165449: Debug (IsoHandlerManager.cpp)[ 528] setThreadParameters: (0x80534e0) switch to: (rt=0, prio=1)...
01389165556: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase
01389165650: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase
01389165705: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase' not found
01389165789: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase_xmit
01389165886: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase_xmit
01389165929: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase_xmit' not found
01389166018: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase_recv
01389166106: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase_recv
01389166157: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase_recv' not found
01389166195: Debug (PosixThread.cpp)[ 245] DropRealTime: (ISOXMT, 0x80560c0) Drop realtime
01389166276: Debug (PosixThread.cpp)[ 245] DropRealTime: (ISORCV, 0x8056230) Drop realtime
01389166316: Debug (ieee1394service.cpp)[ 428] setThreadParameters: Switching CycleTimerHelper to (rt=0, prio=1)
01389166358: Debug (CycleTimerHelper.cpp)[ 231] setThreadParameters: (0x8053520) switch to: (rt=0, prio=1)...
01389166425: Debug (PosixThread.cpp)[ 245] DropRealTime: (CTRHLP, 0x8055e70) Drop realtime
01389166478: Debug (ieee1394service.cpp)[1612] setThreadParameters: (0x8055bc8) switch to: (rt=0, prio=1)...
01389166514: Debug (PosixThread.cpp)[ 245] DropRealTime: (ARMRT, 0x8055be8) Drop realtime
01389166639: Debug (ieee1394service.cpp)[1224] addBusResetHandler: Adding busreset handler (0x80563d8)
01389166750: Debug (Element.cpp)[ 129] setVerboseLevel: Setting verbose level to 8...
01389166802: Debug (StreamProcessorManager.cpp)[1491] setVerboseLevel: Setting verbose level to 8...
01389166850: Debug (Thread.h)[ 124] setVerboseLevel: (ISOXMT) Setting verbose level to 8...
01389166897: Debug (IsoHandlerManager.cpp)[ 445] setVerboseLevel: Setting verbose level to 8...
01389166928: Debug (Thread.h)[ 124] setVerboseLevel: (ISORCV) Setting verbose level to 8...
01389166965: Debug (IsoHandlerManager.cpp)[ 445] setVerboseLevel: Setting verbose level to 8...
01389166995: Debug (IsoHandlerManager.cpp)[1131] setVerboseLevel: Setting verbose level to 8...
01389167035: Debug (ieee1394service.cpp)[1513] setVerboseLevel: Setting verbose level to 8...
01389167070: Debug (devicemanager.cpp)[1165] setVerboseLevel: Setting verbose level to 8...
01389167122: Debug (devicemanager.cpp)[ 358] discover: Starting discovery...
01389167201: Debug (Element.cpp)[ 129] setVerboseLevel: Setting verbose level to 8...
01389167252: Debug (StreamProcessorManager.cpp)[1491] setVerboseLevel: Setting verbose level to 8...
01389167289: Debug (Thread.h)[ 124] setVerboseLevel: (ISOXMT) Setting verbose level to 8...
01389167332: Debug (IsoHandlerManager.cpp)[ 445] setVerboseLevel: Setting verbose level to 8...
01389167363: Debug (Thread.h)[ 124] setVerboseLevel: (ISORCV) Setting verbose level to 8...
01389167401: Debug (IsoHandlerManager.cpp)[ 445] setVerboseLevel: Setting verbose level to 8...
01389167432: Debug (IsoHandlerManager.cpp)[1131] setVerboseLevel: Setting verbose level to 8...
01389167481: Debug (ieee1394service.cpp)[1513] setVerboseLevel: Setting verbose level to 8...
01389167516: Debug (devicemanager.cpp)[1165] setVerboseLevel: Setting verbose level to 8...
01389167580: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01389167622: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01389167664: Debug (devicemanager.cpp)[ 385] discover: Probing node 0...
01389167699: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01389167740: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01389167842: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01389163438: Debug (CycleTimerHelper.cpp)[ 195] Init: Initialize 0x8053520...
01389170754: Debug (ieee1394service.cpp)[1224] addBusResetHandler: Adding busreset handler (0x8055f58)
01389170836: Debug (PosixThread.cpp)[  78] ThreadHandler: (CTRHLP) ThreadHandler: start 0x8055e70
01389170876: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRHLP, 0x8055e98) unlock
01389170918: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01389170967: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01389171029: Debug (CycleTimerHelper.cpp)[ 393] Execute: (0x8053520) have to retry CTR read, diff unrealistic: diff: -389455081, max: +/- 3072 (try: 10) 0
01389165180: Debug (PosixThread.cpp)[  78] ThreadHandler: (ISOXMT) ThreadHandler: start 0x80560c0
01389171110: Debug (PosixMutex.cpp)[ 180] Unlock: (ISOXMT, 0x80560e8) unlock
01389171148: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389165431: Debug (PosixThread.cpp)[  78] ThreadHandler: (ISORCV) ThreadHandler: start 0x8056230
01389171250: Debug (PosixMutex.cpp)[ 180] Unlock: (ISORCV, 0x8056258) unlock
01389171296: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389174688: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01389174749: Debug (CycleTimerHelper.cpp)[ 308] initDLL:  (0x8053520) First run
01389174785: Debug (CycleTimerHelper.cpp)[ 310] initDLL:   DLL bandwidth: 0.500000 Hz (rel: 0.100000)
01389174884: Debug (CycleTimerHelper.cpp)[ 313] initDLL:   usecs/update: 200000, ticks/update: 4915200, m_dll_e2: 4915200.000000
01389174933: Debug (CycleTimerHelper.cpp)[ 316] initDLL:   usecs current: 1249227566116871.000000, next: 1249227566316871.000000
01389174988: Debug (CycleTimerHelper.cpp)[ 319] initDLL:   ticks current: 2756364460.000000, next: 2761279660.000000
01389175045: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2756371812 - DLL 2756371808 = 0000000004 (lag)
01389175094: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01389175144: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01389175200: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227566316871/1249227566316871.000000 (now: 1249227566117327, diff=199544) ...
01389182684: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389182745: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389194679: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389194731: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389206679: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389206732: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389218680: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389218732: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389230680: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389230730: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389242680: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389242733: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389254681: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389254733: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389266692: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389266743: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389278684: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389278743: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389290682: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389290739: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389302683: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389302734: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389314682: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389314734: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389326683: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389326746: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389338738: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389338817: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389350685: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389350739: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389362684: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389362738: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389374685: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389374739: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389378691: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01389378735: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01389378782: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01389378885: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2761381605 - DLL 2761381384 = 0000000221 (lag)
01389378930: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01389378974: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01389379012: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227566516871/1249227566516871.000000 (now: 1249227566321138, diff=195733) ...
01389386689: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389386739: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389398686: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389398728: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389410687: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389410731: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389422687: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389422732: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389434688: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389434732: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389446688: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389446731: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389458688: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389458732: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389470687: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389470730: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389482687: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389482729: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389494689: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389494733: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389506689: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389506733: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389518691: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389518737: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389530691: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389530733: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389542692: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389542736: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389554691: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389554737: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389566692: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389566737: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389578696: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01389578734: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01389578789: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01389578832: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2766295729 - DLL 2766295482 = 0000000247 (lag)
01389578877: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01389578912: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01389578959: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227566716871/1249227566716871.000000 (now: 1249227566521085, diff=195786) ...
01389579022: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389579074: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389590694: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389590763: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389602694: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389602747: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389614694: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389614747: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389626694: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389626746: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389638695: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389638746: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389650698: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389650764: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389662695: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389662745: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389674696: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389674749: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389686696: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389686749: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389698699: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389698757: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389710697: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389710751: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389722697: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389722748: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389734698: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389734749: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389746698: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389746749: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389758699: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389758751: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389770700: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389770755: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389778702: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01389778747: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01389778794: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01389778847: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2771211532 - DLL 2771211368 = 0000000164 (lag)
01389778885: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01389778927: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01389778965: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227566916871/1249227566916871.000000 (now: 1249227566721092, diff=195779) ...
01389782705: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389782752: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389794703: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389794745: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389806700: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389806743: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389818702: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389818776: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389830702: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389830746: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389842703: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389842749: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389854702: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389854752: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389866704: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389866749: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389878703: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389878746: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389890704: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389890747: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389902702: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389902747: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389914702: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389914745: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389926705: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389926749: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389938705: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389938750: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389950706: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389950750: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389962706: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389962752: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389974707: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389974751: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389978711: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01389978748: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01389978802: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01389978844: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2776126901 - DLL 2776126852 = 0000000049 (lag)
01389978892: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01389978925: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01389978971: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227567116871/1249227567116871.000000 (now: 1249227566921097, diff=195774) ...
01389986709: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389986765: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01389998708: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01389998758: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390010717: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390010771: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390022708: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390022759: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390034709: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390034761: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390046709: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390046788: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390058711: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390058781: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390070711: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390070764: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390082711: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390082764: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390094710: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390094762: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390106711: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390106765: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390118711: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390118762: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390130712: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390130767: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390142712: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390142770: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390154712: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390154767: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390166714: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390166764: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390174728: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC0, addr = 0x0000FFFFF0000400, length = 1
01390174782: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01390178723: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01390178767: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01390178813: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01390178865: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2781042811 - DLL 2781042847 = -000000036 (lead)
01390178902: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01390178945: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01390178983: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227567316871/1249227567316871.000000 (now: 1249227567121109, diff=195762) ...
01390179068: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390179112: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390179165: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01390190721: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390190805: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390202715: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390202768: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390214715: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390214769: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390226716: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390226765: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390238715: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390238770: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390250717: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390250769: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390262716: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390262804: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390274719: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390274773: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390286720: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390286777: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390298718: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390298770: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390310718: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390310769: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390322719: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390322772: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390334719: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390334773: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390346721: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390346786: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390358719: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390358773: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390370721: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390370771: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390378723: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01390378770: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01390378818: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01390378874: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2785958470 - DLL 2785958536 = -000000066 (lead)
01390378913: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01390378959: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01390379000: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227567516871/1249227567516871.000000 (now: 1249227567321127, diff=195744) ...
01390382727: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390382775: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390394721: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390394764: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390406722: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390406766: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390418723: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390418767: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390430722: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390430767: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390442722: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390442766: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390454723: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390454767: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390466725: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390466768: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390478724: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390478767: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390490724: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390490767: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390502727: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390502775: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390514727: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390514773: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390526725: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390526767: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390538726: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390538768: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390550726: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390550769: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390562728: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390562782: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390574727: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390574771: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390578731: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01390578767: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01390578822: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01390578866: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2790873685 - DLL 2790873753 = -000000068 (lead)
01390578911: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01390578943: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01390578988: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227567716871/1249227567716871.000000 (now: 1249227567521114, diff=195757) ...
01390586730: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390586786: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390598729: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390598781: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390610730: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390610780: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390622728: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390622781: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390634730: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390634781: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390646730: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390646782: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390658731: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390658785: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390670731: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390670783: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390682732: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390682783: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390694758: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390694815: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390706733: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390706787: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390718733: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390718786: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390730733: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390730813: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390742733: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390742784: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390754744: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390754797: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390766734: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390766785: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390778740: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01390778786: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01390778830: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01390778892: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2795789750 - DLL 2795789783 = -000000033 (lead)
01390778929: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01390778973: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01390779015: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227567916871/1249227567916871.000000 (now: 1249227567721141, diff=195730) ...
01390779086: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390779130: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390790733: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390790779: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390802737: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390802785: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390814736: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390814781: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390826736: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390826778: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390838737: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390838780: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390850739: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390850781: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390862738: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390862780: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390874738: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390874781: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390886738: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390886781: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390898738: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390898781: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390910737: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390910779: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390922740: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390922781: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390934740: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390934783: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390946742: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390946787: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390958741: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390958832: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390970742: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390970786: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390978744: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01390978781: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01390978833: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01390978876: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2800704802 - DLL 2800704799 = 0000000003 (lag)
01390978922: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01390978956: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01390979002: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227568116871/1249227568116871.000000 (now: 1249227567921128, diff=195743) ...
01390982748: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390982805: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01390994743: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01390994796: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391006744: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391006797: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391018743: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391018794: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391030743: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391030794: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391042745: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391042797: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391054744: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391054807: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391066745: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391066798: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391078745: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391078799: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391090746: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391090796: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391102746: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391102795: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391114746: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391114798: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391126746: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391126797: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391138748: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391138800: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391150748: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391150800: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391158749: Debug (Watchdog.cpp)[ 119] Execute: (0x80536e8) watchdog 0x80536b0 hartbeat
01391162751: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391162797: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391174748: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391174791: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391178751: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01391178819: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01391178879: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01391178922: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2805621344 - DLL 2805621310 = 0000000034 (lag)
01391178969: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01391179002: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01391179051: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227568316871/1249227568316871.000000 (now: 1249227568121177, diff=195694) ...
01391186761: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391186826: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC0, addr = 0x0000FFFFF0000400, length = 1
01391186885: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01391186867: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391190787: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01391198755: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391202752: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391210749: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391214751: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391222749: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391226751: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391234747: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391238751: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391246750: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391250762: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391258750: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391262752: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391270750: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391274752: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391282751: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391286755: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391294778: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391298753: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391306752: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391310754: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391318752: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391322754: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391330750: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391334754: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391342755: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391346756: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391354754: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391358755: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391366754: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391370757: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391378759: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01391378797: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01391378852: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01391378895: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2810536099 - DLL 2810536081 = 0000000018 (lag)
01391378940: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01391379008: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01391379062: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227568516871/1249227568516871.000000 (now: 1249227568321188, diff=195683) ...
01391379130: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391382762: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391390754: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391394756: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391402756: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391406757: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391414756: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391418758: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391426756: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391430760: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391438756: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391442759: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391450757: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391454759: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391462758: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391466760: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391474757: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391478760: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391486758: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391490760: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391498768: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391502760: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391510759: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391514761: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391522759: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391526762: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391534761: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391538762: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391546760: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391550762: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391558760: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391562762: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391570761: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391574769: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01391574806: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01391574858: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01391574900: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2815353339 - DLL 2815353333 = 0000000006 (lag)
01391574946: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01391574980: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01391575026: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227568716871/1249227568716871.000000 (now: 1249227568517152, diff=199719) ...
01391575088: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391582763: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391586763: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391594763: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391598763: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391606762: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391610764: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391618762: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391622767: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391630764: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391634767: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391642764: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391646765: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391654764: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391658767: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391666764: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391670767: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391678765: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391682767: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391690765: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391694795: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391702766: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391706768: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391714766: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391718769: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391726767: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391730768: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391738766: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391742769: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391750768: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391754769: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391762768: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391766771: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391774773: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01391774810: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01391774864: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01391774919: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2820269217 - DLL 2820269225 = -000000008 (lead)
01391774966: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01391775000: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01391775045: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227568916871/1249227568916871.000000 (now: 1249227568717171, diff=199700) ...
01391775109: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391778775: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391786768: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391790771: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391798770: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391802772: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391810770: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391814773: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391822769: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391826772: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391834770: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391838773: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391846771: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391850774: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391858772: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391862774: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391870771: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391874773: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391882772: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391886774: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391894773: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391898774: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391906772: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391910776: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391918773: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391922776: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391930773: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391934776: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391942774: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391946776: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391954774: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391958778: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391966775: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391970777: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391974779: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01391974826: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01391974870: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01391974923: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2825184752 - DLL 2825184744 = 0000000008 (lag)
01391974959: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01391975001: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01391975038: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227569116871/1249227569116871.000000 (now: 1249227568917165, diff=199706) ...
01391978781: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391982778: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01391990785: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01391994787: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392002777: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392006779: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392014777: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392018778: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392026777: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392030778: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392038777: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392042780: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392050875: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392054786: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392062780: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392066780: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392074779: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392078781: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392086779: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392090781: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392098779: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392102783: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392110780: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392114782: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392122781: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392126783: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392134780: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392138783: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392146781: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392150785: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392158782: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392162784: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392170782: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392174789: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01392174835: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01392174879: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01392174932: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2830100414 - DLL 2830100418 = -000000004 (lead)
01392174969: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01392175011: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01392175050: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227569316871/1249227569316871.000000 (now: 1249227569117176, diff=199695) ...
01392175126: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392182783: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392186784: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392194784: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392198803: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC0, addr = 0x0000FFFFF0000400, length = 1
01392198865: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01392198848: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392202821: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01392206797: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392214782: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392218784: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392226784: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392230787: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392238784: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392242797: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392250786: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392254787: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392262785: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392266787: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392274786: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392278789: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392286786: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392290788: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392298787: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392302789: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392310791: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392314790: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392322787: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392326789: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392334787: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392338841: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392346790: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392350791: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392358789: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392362790: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392370789: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392374796: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01392374836: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01392374892: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01392374938: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2835015953 - DLL 2835015972 = -000000019 (lead)
01392374987: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01392375021: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01392375067: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227569516871/1249227569516871.000000 (now: 1249227569317194, diff=199677) ...
01392375133: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392382791: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392386792: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392394791: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392398793: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392406791: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392410793: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392418791: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392422793: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392430791: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392434794: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392442793: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392446794: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392454792: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392458794: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392466792: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392470794: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392478793: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392482795: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392490804: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392494795: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392502793: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392506797: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392514794: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392518796: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392526794: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392530797: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392538797: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392542797: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392550795: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392554798: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392562796: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392566798: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392574801: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01392574840: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01392574896: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01392574942: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2839931491 - DLL 2839931480 = 0000000011 (lag)
01392574992: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01392575028: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01392575078: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227569716871/1249227569716871.000000 (now: 1249227569517204, diff=199667) ...
01392575142: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392578802: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392586798: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392590799: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392598797: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392602799: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392610798: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392614801: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392622798: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392626800: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392634799: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392638801: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392646798: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392650802: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392658799: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392662799: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392670798: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392674803: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392682801: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392686802: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392694828: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392698804: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392706801: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392710803: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392718801: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392722803: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392730802: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392734804: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392742803: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392746804: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392754803: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392758805: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392766802: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392770806: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392774809: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01392774854: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01392774900: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01392774952: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2844847139 - DLL 2844847150 = -000000011 (lead)
01392774989: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01392775031: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01392775068: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227569916871/1249227569916871.000000 (now: 1249227569717195, diff=199676) ...
01392778813: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392782807: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392790805: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392794809: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392802804: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392806807: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392814805: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392818807: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392826806: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392830808: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392838806: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392842808: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392850806: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392854809: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392862806: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392866809: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392874808: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392878809: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392886807: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392890809: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392898807: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392902810: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392910808: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392914810: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392922810: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392926811: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392934809: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392938811: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392946809: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392950812: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392958810: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392962812: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392970813: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392974816: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01392974861: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01392974906: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01392974958: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2849762732 - DLL 2849762719 = 0000000013 (lag)
01392974995: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01392975037: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01392975075: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227570116871/1249227570116871.000000 (now: 1249227569917201, diff=199670) ...
01392975150: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392982812: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392986823: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01392994809: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01392998812: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393006812: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393010814: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393018813: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393022814: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393030813: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393034815: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393042813: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393046815: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393054814: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393058815: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393066815: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393070816: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393078813: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393082817: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393090812: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393094815: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393102813: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393106817: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393114817: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393118818: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393126816: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393130818: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393138817: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393142819: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393150816: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393154831: Debug (Watchdog.cpp)[  65] Execute: (0x8053770) watchdog 0x80536b0 still alive
01393154884: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393158821: Debug (Watchdog.cpp)[ 119] Execute: (0x80536e8) watchdog 0x80536b0 hartbeat
01393162822: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393166820: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393174821: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01393174867: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01393174913: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01393174998: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2854679097 - DLL 2854679107 = -000000010 (lead)
01393175037: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01393175080: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01393175119: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227570316871/1249227570316871.000000 (now: 1249227570117245, diff=199626) ...
01393175191: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393178825: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393186819: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393190820: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393198818: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393202820: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393210835: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC0, addr = 0x0000FFFFF0000400, length = 1
01393210898: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01393214825: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393210881: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393214908: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01393226829: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393226913: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393238823: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393238880: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393250821: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393250872: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393262824: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393262875: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393274823: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393274875: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393286824: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393286873: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393298823: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393298874: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393310825: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393310867: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393322828: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393322877: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393334824: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393334869: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393346827: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393346882: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393358827: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393358872: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393370826: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393370870: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393374831: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01393374867: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01393374915: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01393374960: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2859593616 - DLL 2859593624 = -000000008 (lead)
01393375036: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01393375075: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01393375115: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227570516871/1249227570516871.000000 (now: 1249227570317241, diff=199630) ...
01393382829: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393382879: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393394827: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393394872: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393406829: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393406873: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393418828: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393418871: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393430827: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393430869: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393442828: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393442871: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393454830: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393454873: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393466829: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393466870: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393478829: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393478872: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393490830: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393490874: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393502832: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393502874: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393514831: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393514872: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393526831: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393526873: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393538830: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393538873: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393550831: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393550873: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393562833: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393562877: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393574838: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01393574875: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01393574921: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01393574967: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2864509237 - DLL 2864509230 = 0000000007 (lag)
01393575004: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01393575040: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01393575079: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227570716871/1249227570716871.000000 (now: 1249227570517205, diff=199666) ...
01393575143: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393575188: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393586834: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393586879: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393598836: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393598883: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393610834: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393610879: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393622835: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393622880: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393634836: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393634879: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393646834: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393646876: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393658836: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393658878: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393670836: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393670879: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393682838: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393682879: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393694866: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393694916: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393706838: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393706882: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393718838: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393718882: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393730848: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393730892: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393742840: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393742883: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393754840: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393754882: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393766840: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393766882: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393774842: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01393774879: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01393774923: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01393774967: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2869424654 - DLL 2869424652 = 0000000002 (lag)
01393775004: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01393775037: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01393775075: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227570916871/1249227570916871.000000 (now: 1249227570717201, diff=199670) ...
01393778847: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393778892: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393790842: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393790885: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393802842: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393802886: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393814841: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393814883: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393826843: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393826890: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393838844: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393838887: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393850843: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393850886: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393862842: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393862885: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393874843: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393874887: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393886846: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393886887: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393898844: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393898886: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393910844: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393910885: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393922845: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393922888: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393934847: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393934890: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393946846: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393946886: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393958846: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393958889: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393970847: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393970890: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393974852: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01393974889: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01393974935: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01393974978: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2874340348 - DLL 2874340337 = 0000000011 (lag)
01393975018: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01393975051: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01393975091: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227571116871/1249227571116871.000000 (now: 1249227570917218, diff=199653) ...
01393982850: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393982898: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01393994847: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01393994891: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394006848: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394006892: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394018849: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394018892: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394030849: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394030891: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394042849: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394042893: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394054852: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394054948: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394066851: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394066897: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394078852: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394078894: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394090849: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394090893: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394102852: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394102894: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394114852: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394114893: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394126853: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394126896: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394138853: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394139073: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394150859: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394150936: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394162854: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394162898: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394174862: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01394174900: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01394174950: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01394174994: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2879256159 - DLL 2879256150 = 0000000009 (lag)
01394175032: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01394175066: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01394175104: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227571316871/1249227571316871.000000 (now: 1249227571117230, diff=199641) ...
01394175172: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394175217: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394186856: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394186901: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394198855: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394198897: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394210856: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394210897: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394222873: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC0, addr = 0x0000FFFFF0000400, length = 1
01394222936: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01394222981: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394222919: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394230865: Error (configrom.cpp)[ 150] initialize: Could not parse config rom of node 0 on port 0
01394230942: Debug (devicemanager.cpp)[ 402] discover: Could not read config rom from device (node id 0). Skip device discovering for this node
01394230985: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01394231020: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01394231051: Debug (devicemanager.cpp)[ 385] discover: Probing node 1...
01394231085: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01394231115: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01394231238: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01394232100: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
01394232167: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01394234869: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394234922: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01394235708: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
01394235770: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01394238869: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394238921: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01394239751: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
01394239819: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01394242868: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01394243658: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
01394243719: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01394246869: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394246921: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01394247696: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
01394247756: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01394250868: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394254860: Error (configrom.cpp)[ 150] initialize: Could not parse config rom of node 1 on port 0
01394254903: Debug (devicemanager.cpp)[ 402] discover: Could not read config rom from device (node id 1). Skip device discovering for this node
01394254939: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01394254976: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01394255007: Debug (devicemanager.cpp)[ 385] discover: Probing node 2...
01394255040: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01394255072: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01394255102: Debug (devicemanager.cpp)[ 388] discover: Skipping local node (2)...
01394255132: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01394255165: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01394255211: Debug (PosixMutex.cpp)[  94] Lock: (DEVLST, 0x80525d8) lock
01394255279: Debug (DeviceStringParser.cpp)[ 376] show: DeviceStringParser: 0x8052778
01394255377: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01394255422: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01394255455: Debug (devicemanager.cpp)[ 560] discover: Probing node 0...
01394255485: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01394255519: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01394255587: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01394258874: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394262860: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394270857: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394274858: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394282857: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394286859: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394294860: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394298857: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394306857: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394310860: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394318859: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394322860: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394330858: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394334861: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394342862: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394346861: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394354859: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394358888: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394366859: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394370861: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394374865: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01394374903: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01394374952: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01394374998: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2884171683 - DLL 2884171674 = 0000000009 (lag)
01394375040: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01394375077: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01394375119: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227571516871/1249227571516871.000000 (now: 1249227571317246, diff=199625) ...
01394378866: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394382862: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394390860: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394394862: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394402860: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394406863: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394414861: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394418861: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394426859: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394430862: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394438861: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394442864: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394450862: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394454865: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394462862: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394466865: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394474873: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394478865: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394486863: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394490867: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394498864: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394502867: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394510864: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394514867: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394522862: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394526866: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394534866: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394538867: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394546865: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394550869: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394558866: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394562868: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394570866: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394574874: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01394574911: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01394574957: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01394575001: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2889087161 - DLL 2889087162 = -000000001 (lead)
01394575039: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01394575077: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01394575118: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227571716871/1249227571716871.000000 (now: 1249227571517244, diff=199627) ...
01394575183: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394582868: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394586870: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394594869: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394598869: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394606868: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394610870: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394618868: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394622870: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394630869: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394634871: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394642869: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394646921: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394654869: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394658872: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394666870: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394670872: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394678870: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394682872: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394690870: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394694899: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394702871: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394706875: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394714872: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394718875: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394726872: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394730875: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394738872: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394742875: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394750873: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394754876: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394762873: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394766876: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394774878: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01394774915: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01394774994: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01394775040: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2894003563 - DLL 2894003575 = -000000012 (lead)
01394775077: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01394775111: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01394775148: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227571916871/1249227571916871.000000 (now: 1249227571717275, diff=199596) ...
01394775214: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394778882: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394786874: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394790877: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394798875: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394802876: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394810874: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394814877: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394822875: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394826878: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394834876: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394838878: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394846876: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394850878: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394858876: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394862879: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394870877: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394874879: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394882878: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394886880: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394894878: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394898880: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394906878: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394910880: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394918879: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394922881: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394930879: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394934882: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394942879: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394946882: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394954880: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394958883: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394966879: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394970890: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394974885: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01394974922: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01394974967: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01394975010: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2898918235 - DLL 2898918244 = -000000009 (lead)
01394975046: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01394975081: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01394975118: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227572116871/1249227572116871.000000 (now: 1249227571917245, diff=199626) ...
01394978888: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394982884: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01394990881: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01394994885: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395002883: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395006885: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395014882: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395018884: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395026883: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395030885: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395038967: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395042889: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395050884: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395054886: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395062885: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395066887: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395074884: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395078887: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395086884: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395090887: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395098885: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395102888: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395110885: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395114888: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395122886: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395126888: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395134937: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395138890: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395146887: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395150889: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395158891: Debug (Watchdog.cpp)[ 119] Execute: (0x80536e8) watchdog 0x80536b0 hartbeat
01395158940: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395162890: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395170887: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395174895: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01395174932: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01395174978: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01395175022: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2903833947 - DLL 2903833949 = -000000002 (lead)
01395175058: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01395175090: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01395175129: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227572316871/1249227572316871.000000 (now: 1249227572117255, diff=199616) ...
01395175194: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395182889: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395186891: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395194889: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395198891: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395206888: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395210891: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395218899: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395222892: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395230890: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395234891: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395242890: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395246892: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395254890: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395258892: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395262908: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC0, addr = 0x0000FFFFF0000400, length = 1
01395262952: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01395266899: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01395267729: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395270901: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395278892: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395282895: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395290892: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395294898: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395302890: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395306892: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395314895: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395318896: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395326893: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395330895: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395338944: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395342897: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395350894: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395354897: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395362896: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395366896: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395374902: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01395374947: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01395374994: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01395375037: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2908749760 - DLL 2908749763 = -000000003 (lead)
01395375074: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01395375108: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01395375147: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227572516871/1249227572516871.000000 (now: 1249227572317270, diff=199601) ...
01395375212: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395378901: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395386895: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395390898: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395398893: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395402896: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395410896: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395414899: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395422896: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395426899: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395434897: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395438899: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395446897: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395450899: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395458898: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395462900: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395470900: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395474900: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395482899: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395486901: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395494899: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395498901: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395506901: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395510901: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395518900: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395522902: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395530901: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395534902: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395542901: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395546902: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395554902: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395558903: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395566901: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395570904: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395574906: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01395574943: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01395574988: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01395575033: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2913665087 - DLL 2913665088 = -000000001 (lead)
01395575070: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01395575102: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01395575142: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227572716871/1249227572716871.000000 (now: 1249227572517266, diff=199605) ...
01395578908: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395582905: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395590902: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395594904: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395602904: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395606906: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395614903: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395618906: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395626903: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395630906: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395638904: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395642908: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395650906: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395654907: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395662905: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395666907: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395674905: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395678908: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395686906: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395690908: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395698911: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395702909: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395710908: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395714919: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395722907: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395726909: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395734908: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395738910: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395746910: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395750910: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395758908: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395762911: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395770909: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395774915: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01395774951: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01395774999: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01395775044: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2918580747 - DLL 2918580735 = 0000000012 (lag)
01395775081: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01395775113: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01395775151: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227572916871/1249227572916871.000000 (now: 1249227572717276, diff=199595) ...
01395775214: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395782910: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395786911: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395794914: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395798912: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395806910: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395810912: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395818911: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395822913: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395830911: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395834913: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395842912: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395846911: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395854910: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395858912: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395866912: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395870914: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395878914: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395882915: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395890914: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395894915: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395902913: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395906915: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395914914: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395918916: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395926915: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395930916: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395938916: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395942917: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395950915: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395954917: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395962925: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395966917: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395974919: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01395974954: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01395975002: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01395975046: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2923496241 - DLL 2923496227 = 0000000014 (lag)
01395975083: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01395975116: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01395975154: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227573116871/1249227573116871.000000 (now: 1249227572917278, diff=199593) ...
01395975217: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395978921: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395986918: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01395990919: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01395998917: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396002921: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396010918: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396014919: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396022917: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396026920: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396034919: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396038920: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396046919: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396050990: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396058919: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396062923: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396070919: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396074921: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396082921: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396086922: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396094921: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396098923: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396106921: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396110924: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396118921: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396122924: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396130923: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396134924: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396142922: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396146924: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396154922: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396158925: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396166922: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396170926: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396174928: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01396174962: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01396175009: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01396175054: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2928411849 - DLL 2928411855 = -000000006 (lead)
01396175089: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01396175121: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01396175159: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227573316871/1249227573316871.000000 (now: 1249227573117284, diff=199587) ...
01396178931: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396182927: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396190924: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396194925: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396202924: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396206926: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396214925: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396218926: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396226926: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396230927: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396238925: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396242927: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396250925: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396254928: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396262926: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396266928: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396274944: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC0, addr = 0x0000FFFFF0000400, length = 1
01396274988: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01396275031: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396278930: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396278976: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01396286932: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396290930: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396298928: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396302930: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396310928: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396314930: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396322931: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396326932: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396334928: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396338983: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396346929: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396350932: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396358930: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396362931: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396370929: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396374938: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01396374975: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01396375023: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01396375069: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2933327639 - DLL 2933327653 = -000000014 (lead)
01396375105: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01396375136: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01396375174: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227573516871/1249227573516871.000000 (now: 1249227573317298, diff=199573) ...
01396375239: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396382962: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396386934: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396394929: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396398931: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396406929: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396410934: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396418931: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396422936: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396430932: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396434934: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396442933: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396446935: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396454933: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396458945: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396466933: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396470936: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396478933: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396482936: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396490935: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396494937: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396502934: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396506937: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396514935: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396518938: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396526936: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396530938: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396538936: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396542938: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396550936: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396554940: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396562937: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396566940: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396574941: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01396574978: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01396575026: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01396575071: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2938243123 - DLL 2938243118 = 0000000005 (lag)
01396575108: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01396575141: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01396575181: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227573716871/1249227573716871.000000 (now: 1249227573517305, diff=199566) ...
01396575243: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396578943: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396586938: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396590940: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396598937: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396602940: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396610938: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396614942: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396622938: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396626941: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396634940: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396638941: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396646940: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396650942: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396658941: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396662944: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396670940: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396674943: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396682941: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396686943: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396694970: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396698945: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396706952: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396710946: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396718942: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396722945: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396730941: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396734943: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396742943: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396746945: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396754944: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396758947: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396766944: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396770947: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396774948: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01396774985: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01396775067: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01396775119: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2943159708 - DLL 2943159714 = -000000006 (lead)
01396775155: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01396775189: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01396775231: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227573916871/1249227573916871.000000 (now: 1249227573717355, diff=199516) ...
01396778952: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396782947: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396790945: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396794950: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396802945: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396806949: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396814946: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396818948: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396826944: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396830946: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396838944: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396842949: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396850947: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396854950: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396862947: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396866950: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396874948: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396878950: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396886948: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396890950: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396898948: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396902952: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396910949: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396914951: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396922949: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396926952: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396934950: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396938951: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396946950: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396950953: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396958951: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396962952: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396970951: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396974956: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01396974994: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01396975040: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01396975083: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2948074269 - DLL 2948074248 = 0000000021 (lag)
01396975120: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01396975152: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01396975190: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227574116871/1249227574116871.000000 (now: 1249227573917314, diff=199557) ...
01396975284: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396982953: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396986954: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01396994952: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01396998955: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397006953: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397010956: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397018973: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397022959: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397030953: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397034956: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397042953: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397046959: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397054954: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397058956: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397066954: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397070957: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397078955: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397082957: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397090956: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397094959: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397102955: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397106958: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397114956: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397118959: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397126956: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397130960: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397138957: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397142961: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397150957: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397154965: Debug (Watchdog.cpp)[  65] Execute: (0x8053770) watchdog 0x80536b0 still alive
01397155016: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397158964: Debug (Watchdog.cpp)[ 119] Execute: (0x80536e8) watchdog 0x80536b0 hartbeat
01397162961: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397166960: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397174962: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01397174998: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01397175049: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01397175095: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2952989988 - DLL 2952989974 = 0000000014 (lag)
01397175132: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01397175164: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01397175204: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227574316871/1249227574316871.000000 (now: 1249227574117328, diff=199543) ...
01397175268: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397178965: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397186958: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397190965: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397198960: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397202972: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397210959: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397214962: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397222960: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397226962: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397234960: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397238965: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397246960: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397250963: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397258961: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397262963: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397270961: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397274963: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397282962: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397286983: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC0, addr = 0x0000FFFFF0000400, length = 1
01397287045: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01397287028: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397291001: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01397294985: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397302964: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397306965: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397314964: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397318965: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397326964: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397330966: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397339017: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397342968: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397350964: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397354967: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397362965: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397366967: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397374969: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01397375007: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01397375057: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01397375104: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2957905625 - DLL 2957905616 = 0000000009 (lag)
01397375141: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01397375173: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01397375212: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227574516871/1249227574516871.000000 (now: 1249227574317336, diff=199535) ...
01397375277: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397378973: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397386967: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397390968: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397398970: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397402969: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397410967: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397414970: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397422967: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397426970: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397434969: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397438970: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397446968: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397450981: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397458968: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397462971: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397470970: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397474971: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397482970: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397486981: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397494969: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397498972: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397506970: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397510972: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397518970: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397522973: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397530974: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397534973: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397542971: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397546973: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397554972: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397558974: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397566972: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397570974: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397574977: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01397575012: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01397575058: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01397575104: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2962821041 - DLL 2962821046 = -000000005 (lead)
01397575141: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01397575172: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01397575211: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227574716871/1249227574716871.000000 (now: 1249227574517335, diff=199536) ...
01397578979: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397582975: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397590973: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397594975: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397602973: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397606973: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397614971: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397618974: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397626975: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397630977: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397638974: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397642978: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397650975: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397654977: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397662975: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397666978: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397674977: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397678978: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397686976: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397690978: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397698989: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397702979: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397710976: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397714977: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397722979: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397726979: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397734977: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397738980: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397746978: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397750981: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397758979: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397762981: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397770980: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397774985: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01397775021: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01397775068: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01397775113: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2967736699 - DLL 2967736726 = -000000027 (lead)
01397775150: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01397775183: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01397775222: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227574916871/1249227574916871.000000 (now: 1249227574717346, diff=199525) ...
01397775286: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397782981: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397786982: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397794983: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397798983: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397806980: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397810983: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397818982: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397822983: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397830981: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397834984: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397842982: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397846984: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397854982: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397858984: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397866983: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397870986: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397878983: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397882986: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397890984: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397894986: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397902984: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397906986: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397914985: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397918987: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397926984: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397930987: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397938985: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397942987: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397950986: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397954988: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397962987: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397966988: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397974989: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01397975024: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01397975070: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01397975115: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2972652166 - DLL 2972652164 = 0000000002 (lag)
01397975151: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01397975183: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01397975222: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227575116871/1249227575116871.000000 (now: 1249227574917346, diff=199525) ...
01397975286: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397978992: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397986987: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01397990989: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01397998987: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398002991: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398010989: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398014990: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398022988: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398026990: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398034989: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398038991: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398046988: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398051049: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398058991: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398062993: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398070990: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398074992: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398082990: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398086992: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398094990: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398098993: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398106993: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398110994: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398118992: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398122993: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398130992: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398134994: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398142992: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398146995: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398154992: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398158992: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398166992: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398170995: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398174997: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01398175033: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01398175081: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01398175127: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2977567871 - DLL 2977567880 = -000000009 (lead)
01398175162: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01398175194: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01398175237: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227575316871/1249227575316871.000000 (now: 1249227575117361, diff=199510) ...
01398179001: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398182996: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398190994: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398195005: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398202996: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398206996: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398214995: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398218997: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398226995: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398230997: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398238996: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398242998: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398250997: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398254998: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398262996: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398266998: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398274997: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398278999: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398286997: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398290999: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398299015: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC0, addr = 0x0000FFFFF0000400, length = 1
01398299060: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01398299106: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398303004: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01398303630: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398311001: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398315001: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398323000: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398327001: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398335000: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398339051: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398347000: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398351004: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398359000: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398363002: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398371002: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398375006: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01398375042: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01398375091: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01398375137: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2982483565 - DLL 2982483567 = -000000002 (lead)
01398375178: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01398375211: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01398375251: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227575516871/1249227575516871.000000 (now: 1249227575317375, diff=199496) ...
01398375318: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398383002: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398387004: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398395001: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398399005: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398407030: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398411004: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398419002: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398423004: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398431002: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398435004: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398443014: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398447006: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398455003: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398459005: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398467004: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398471006: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398479004: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398483006: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398491004: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398495008: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398503005: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398507007: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398515005: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398519007: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398527005: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398531008: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398539006: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398543010: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398551007: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398555011: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398563007: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398567009: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398575010: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01398575045: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01398575090: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01398575133: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2987398896 - DLL 2987398883 = 0000000013 (lag)
01398575169: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01398575202: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01398575240: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227575716871/1249227575716871.000000 (now: 1249227575517365, diff=199506) ...
01398575303: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398579014: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398587007: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398591011: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398599006: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398603011: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398611009: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398615011: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398623009: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398627012: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398635010: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398639013: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398647010: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398651011: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398659010: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398663012: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398671011: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398675013: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398683012: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398687015: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398695041: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398699015: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398707012: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398711014: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398719013: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398723015: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398731012: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398735016: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398743013: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398747015: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398755014: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398759016: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398767014: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398771016: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398775019: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01398775054: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01398775139: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01398775190: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2992315702 - DLL 2992315690 = 0000000012 (lag)
01398775227: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01398775259: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01398775298: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227575916871/1249227575916871.000000 (now: 1249227575717422, diff=199449) ...
01398779022: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398783018: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398791015: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398795020: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398803017: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398807017: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398815015: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398819018: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398827017: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398831020: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398839017: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398843019: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398851017: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398855019: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398863018: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398867020: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398875018: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398879021: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398887019: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398891021: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398899019: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398903021: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398911019: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398915021: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398923019: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398927023: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398935020: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398939032: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398947020: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398951023: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398959021: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398963023: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398971022: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398975028: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01398975062: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01398975107: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01398975151: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 2997230165 - DLL 2997230172 = -000000007 (lead)
01398975186: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01398975218: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01398975259: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227576116871/1249227576116871.000000 (now: 1249227575917383, diff=199488) ...
01398975358: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398983024: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398987025: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01398995022: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01398999025: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01399007023: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01399011025: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01399019023: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01399023027: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01399031023: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01399035024: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01399043022: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01399047024: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01399055025: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01399059027: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01399067026: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01399071028: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01399079025: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01399083027: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01399091026: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01399095028: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01399103026: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01399107028: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01399115027: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01399119030: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01399127027: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01399131029: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01399139025: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01399143048: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01399151030: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01399155031: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01399159033: Debug (Watchdog.cpp)[ 119] Execute: (0x80536e8) watchdog 0x80536b0 hartbeat
01399163032: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01399167033: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01399175033: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01399175069: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01399175122: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01399175171: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 3002146072 - DLL 3002146076 = -000000004 (lead)
01399175212: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01399175244: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
01399175282: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249227576316871/1249227576316871.000000 (now: 1249227576117407, diff=199464) ...
01399175346: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01399179035: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01399187040: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01399191032: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01399199032: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01399203033: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01399211030: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01399215034: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01399223030: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01399227033: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01399235031: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01399239033: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01399247031: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01399251033: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01399259031: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01399263035: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01399271032: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01399275034: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01399283033: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01399287034: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01399295035: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01399299034: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01399307033: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01399311053: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC0, addr = 0x0000FFFFF0000400, length = 1
01399311098: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01399311142: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01399319037: Error (configrom.cpp)[ 150] initialize: Could not parse config rom of node 0 on port 0
01399319081: Debug (devicemanager.cpp)[ 577] discover: Could not read config rom from device (node id 0). Skip device discovering for this node
01399319117: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01399319150: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01399319180: Debug (devicemanager.cpp)[ 560] discover: Probing node 1...
01399319211: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01399319244: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01399319312: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01399319927: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
01399319992: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01399320044: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01399323047: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01399323600: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
01399323660: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01399323713: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01399327044: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01399327583: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
01399327642: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01399331046: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01399331584: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
01399331643: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01399331694: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
01399335047: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01399335590: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
01399335691: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01399335747: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
01399343040: Error (configrom.cpp)[ 150] initialize: Could not parse config rom of node 1 on port 0
01399343094: Debug (devicemanager.cpp)[ 577] discover: Could not read config rom from device (node id 1). Skip device discovering for this node
01399343132: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01399343165: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01399343197: Debug (devicemanager.cpp)[ 560] discover: Probing node 2...
01399343228: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01399343262: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01399343295: Debug (devicemanager.cpp)[ 563] discover: Skipping local node (2)...
01399343329: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
01399343363: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
01399343399: Debug (devicemanager.cpp)[ 665] discover: Discovery finished...
01399343442: Debug (devicemanager.cpp)[1170] showDeviceInfo: ===== Device Manager =====
01399343487: Debug (Element.cpp)[ 121] show: Element DeviceManager
01399343526: Debug (devicemanager.cpp)[1178] showDeviceInfo: --- IEEE1394 Service  0 ---
01399343574: Debug (ieee1394service.cpp)[1528] show: Port:  0
01399343613: Debug (ieee1394service.cpp)[1529] show:  Name: ohci1394
01399343646: Debug (ieee1394service.cpp)[1531] show:  CycleTimerHelper: 0x8053520, IsoManager: 0x80534e0, WatchDog: 0x80536b0
01399343679: Debug (ieee1394service.cpp)[1536] show:  Time: 03006284948 (122s 2608cy 1172ticks)
Iso handler info:
Dumping IsoHandlerManager Stream handler information...
 State: 2
01399343801: Debug (PosixMutex.cpp)[ 180] Unlock: (DEVLST, 0x80525d8) unlock
01399343874: Debug (Configuration.cpp)[ 138] save: Not saving temporary config file: temporary
01399343914: Debug (Configuration.cpp)[ 135] save: Not saving readonly config file: /usr/local/share/libffado/configuration
01399343947: Debug (PosixMutex.cpp)[  94] Lock: (DEVBR, 0x8052618) lock
01399343979: Debug (PosixMutex.cpp)[  94] Lock: (DEVLST, 0x80525d8) lock
01399344010: Debug (PosixMutex.cpp)[ 180] Unlock: (DEVLST, 0x80525d8) unlock
01399344151: Debug (PosixMutex.cpp)[ 180] Unlock: (DEVBR, 0x8052618) unlock
01399344221: Debug (IsoHandlerManager.cpp)[1068] stopHandlers: enter...
01399344263: Debug (IsoHandlerManager.cpp)[ 936] pruneHandlers: enter...
01399344322: Debug (PosixThread.cpp)[ 190] Stop: (ISOXMT) Stop 0x80560c0 (thread: 0xb3c82b90)
01399344361: Debug (PosixMutex.cpp)[  94] Lock: (ISOXMT, 0x80560e8) lock
01399344413: Debug (PosixThread.cpp)[  90] ThreadHandler: (ISOXMT) ThreadHandler: exit 0x80560c0
01399344492: Debug (PosixMutex.cpp)[ 180] Unlock: (ISOXMT, 0x80560e8) unlock
01399344533: Debug (PosixThread.cpp)[ 197] Stop: (ISOXMT) Stopped 0x80560c0 (thread: (nil))
01399344582: Debug (PosixThread.cpp)[ 190] Stop: (ISORCV) Stop 0x8056230 (thread: 0xb3481b90)
01399344618: Debug (PosixMutex.cpp)[  94] Lock: (ISORCV, 0x8056258) lock
01399347046: Debug (PosixThread.cpp)[  90] ThreadHandler: (ISORCV) ThreadHandler: exit 0x8056230
01399347109: Debug (PosixMutex.cpp)[ 180] Unlock: (ISORCV, 0x8056258) unlock
01399347146: Debug (PosixThread.cpp)[ 197] Stop: (ISORCV) Stopped 0x8056230 (thread: (nil))
01399347198: Debug (PosixThread.cpp)[ 190] Stop: (CTRHLP) Stop 0x8055e70 (thread: 0xb4483b90)
01399347234: Debug (PosixMutex.cpp)[  94] Lock: (CTRHLP, 0x8055e98) lock
01399375039: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
01399375082: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
01399375131: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
01399375177: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 3007061652 - DLL 3007061640 = 0000000012 (lag)
01399375214: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
01399375284: Debug (PosixThread.cpp)[  90] ThreadHandler: (CTRHLP) ThreadHandler: exit 0x8055e70
01399375346: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRHLP, 0x8055e98) unlock
01399375383: Debug (PosixThread.cpp)[ 197] Stop: (CTRHLP) Stopped 0x8055e70 (thread: (nil))
01399375426: Debug (ieee1394service.cpp)[1232] remBusResetHandler: Removing busreset handler (0x8055f58)
01399375464: Debug (ieee1394service.cpp)[1239] remBusResetHandler:  found
01399375531: Debug (PosixThread.cpp)[ 190] Stop: (BUSRST) Stop 0x8055ad8 (thread: 0xb5c86b90)
01399375589: Debug (PosixMutex.cpp)[  94] Lock: (BUSRST, 0x8055b00) lock
01399379044: Debug (PosixThread.cpp)[  90] ThreadHandler: (BUSRST) ThreadHandler: exit 0x8055ad8
01399379103: Debug (PosixMutex.cpp)[ 180] Unlock: (BUSRST, 0x8055b00) unlock
01399379139: Debug (PosixThread.cpp)[ 197] Stop: (BUSRST) Stopped 0x8055ad8 (thread: (nil))
01399379178: Debug (PosixThread.cpp)[ 190] Stop: (ARMSTD) Stop 0x8055b60 (thread: 0xb5485b90)
01399379222: Debug (PosixMutex.cpp)[  94] Lock: (ARMSTD, 0x8055b88) lock
01399383040: Debug (PosixThread.cpp)[  90] ThreadHandler: (ARMSTD) ThreadHandler: exit 0x8055b60
01399383154: Debug (PosixMutex.cpp)[ 180] Unlock: (ARMSTD, 0x8055b88) unlock
01399383200: Debug (PosixThread.cpp)[ 197] Stop: (ARMSTD) Stopped 0x8055b60 (thread: (nil))
01399383243: Debug (PosixThread.cpp)[ 190] Stop: (ARMRT) Stop 0x8055be8 (thread: 0xb4c84b90)
01399383293: Debug (PosixMutex.cpp)[  94] Lock: (ARMRT, 0x8055c10) lock
01399387043: Debug (PosixThread.cpp)[  90] ThreadHandler: (ARMRT) ThreadHandler: exit 0x8055be8
01399387116: Debug (PosixMutex.cpp)[ 180] Unlock: (ARMRT, 0x8055c10) unlock
01399387156: Debug (PosixThread.cpp)[ 197] Stop: (ARMRT) Stopped 0x8055be8 (thread: (nil))
01399387214: Debug (PosixThread.cpp)[ 174] Kill: (WDGCHK) Kill 0x80537a8 (thread: 0xb6487b90)
01399387336: Debug (PosixMutex.cpp)[  94] Lock: (WDGCHK, 0x80537d0) lock
01399387557: Debug (PosixMutex.cpp)[ 180] Unlock: (WDGCHK, 0x80537d0) unlock
01399387613: Debug (PosixThread.cpp)[ 180] Kill: (WDGCHK) Killed 0x80537a8 (thread: 0xb6487b90)
01399387656: Debug (PosixThread.cpp)[ 174] Kill: (WDGHBT) Kill 0x8053720 (thread: 0xb6c88b90)
01399387697: Debug (PosixMutex.cpp)[  94] Lock: (WDGHBT, 0x8053748) lock
01399387826: Debug (PosixMutex.cpp)[ 180] Unlock: (WDGHBT, 0x8053748) unlock
01399387872: Debug (PosixThread.cpp)[ 180] Kill: (WDGHBT) Killed 0x8053720 (thread: 0xb6c88b90)
01399388155: Debug (test-ffado.cpp)[ 190] exitfunction: Debug output flushed...
no message buffer overruns

------=_Part_105409_294723580.1249233090825
Content-Type: text/plain; name=test03.txt
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename=test03.txt

Audio -- PCILynx -- OHCI (on the same host / nosy module for PCILynx)

Plug tests # ./ffado-test ListDevices
-----------------------------------------------
FFADO test and diagnostic utility
Part of the FFADO project -- www.ffado.org
Version: 2.999.0-1602M
(C) 2008, Daniel Wagner, Pieter Palmers
This program comes with ABSOLUTELY NO WARRANTY.
-----------------------------------------------

=== 1394 PORT 0 ===
  Node id  GUID                  VendorId     ModelId   Vendor - Model
02576523703: Error (configrom.cpp)[ 150] initialize: Could not parse config rom of node 0 on port 0
no message buffer overruns



Plug tests # ./ffado-test Discover
-----------------------------------------------
FFADO test and diagnostic utility
Part of the FFADO project -- www.ffado.org
Version: 2.999.0-1602M
(C) 2008, Daniel Wagner, Pieter Palmers
This program comes with ABSOLUTELY NO WARRANTY.
-----------------------------------------------

02435511669: Debug (devicemanager.cpp)[ 358] discover: Starting discovery...
02440574578: Error (configrom.cpp)[ 150] initialize: Could not parse config rom of node 0 on port 0
02440574873: Debug (devicemanager.cpp)[ 402] discover: Could not read config rom from device (node id 0). Skip device discovering for this node
02440598581: Error (configrom.cpp)[ 150] initialize: Could not parse config rom of node 1 on port 0
02440598802: Debug (devicemanager.cpp)[ 402] discover: Could not read config rom from device (node id 1). Skip device discovering for this node
02445662765: Error (configrom.cpp)[ 150] initialize: Could not parse config rom of node 0 on port 0
02445663017: Debug (devicemanager.cpp)[ 577] discover: Could not read config rom from device (node id 0). Skip device discovering for this node
02445686829: Error (configrom.cpp)[ 150] initialize: Could not parse config rom of node 1 on port 0
02445687055: Debug (devicemanager.cpp)[ 577] discover: Could not read config rom from device (node id 1). Skip device discovering for this node
02445687194: Debug (devicemanager.cpp)[ 665] discover: Discovery finished...
02445687376: Debug (devicemanager.cpp)[1170] showDeviceInfo: ===== Device Manager =====
02445687591: Debug (Element.cpp)[ 121] show: Element DeviceManager
02445687792: Debug (devicemanager.cpp)[1178] showDeviceInfo: --- IEEE1394 Service  0 ---
Iso handler info:
Dumping IsoHandlerManager Stream handler information...
 State: 2
no message buffer overruns


Plug tests # ./ffado-test --verbose=8 Discover
-----------------------------------------------
FFADO test and diagnostic utility
Part of the FFADO project -- www.ffado.org
Version: 2.999.0-1602M
(C) 2008, Daniel Wagner, Pieter Palmers
This program comes with ABSOLUTELY NO WARRANTY.
-----------------------------------------------

19495: Debug (Configuration.cpp)[  63] openFile: Could not open file: ~/.ffado/configuration
03552322079: Debug (devicemanager.cpp)[ 194] initialize: Found 1 firewire adapters (ports)
03552322329: Debug (IsoHandlerManager.cpp)[1131] setVerboseLevel: Setting verbose level to 8...
03552322407: Debug (ieee1394service.cpp)[1513] setVerboseLevel: Setting verbose level to 8...
03552322524: Debug (ieee1394service.cpp)[ 422] setThreadParameters: Switching IsoManager to (rt=0, prio=1)
03552322590: Debug (IsoHandlerManager.cpp)[ 528] setThreadParameters: (0x80534e0) switch to: (rt=0, prio=1)...
03552322722: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase
03552322835: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase
03552322880: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase' not found
03552322982: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase_xmit
03552323075: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase_xmit
03552323127: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase_xmit' not found
03552323218: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase_recv
03552323310: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase_recv
03552323364: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase_recv' not found
03552323410: Debug (ieee1394service.cpp)[ 428] setThreadParameters: Switching CycleTimerHelper to (rt=0, prio=1)
03552323460: Debug (CycleTimerHelper.cpp)[ 231] setThreadParameters: (0x8053520) switch to: (rt=0, prio=1)...
03552323580: Debug (Watchdog.cpp)[ 200] start: (0x80536b0) Starting watchdog...
03552323627: Debug (Watchdog.cpp)[ 201] start: Create hartbeat task/thread for 0x80536b0...
03552323687: Debug (Watchdog.cpp)[ 215] start:  hartbeat task: 0x80536e8, thread 0x8053720...
03552323735: Debug (Watchdog.cpp)[ 217] start: Create check task/thread for 0x80536b0...
03552323785: Debug (Watchdog.cpp)[ 231] start:  check task: 0x8053770, thread 0x80537a8...
03552323836: Debug (PosixMutex.cpp)[  94] Lock: (WDGHBT, 0x8053748) lock
03552323964: Debug (PosixMutex.cpp)[  94] Lock: (WDGHBT, 0x8053748) lock
03552324016: Debug (PosixMutex.cpp)[ 180] Unlock: (WDGHBT, 0x8053748) unlock
03552324074: Debug (PosixMutex.cpp)[  94] Lock: (WDGCHK, 0x80537d0) lock
03552324232: Debug (PosixMutex.cpp)[  94] Lock: (WDGCHK, 0x80537d0) lock
03552324286: Debug (PosixMutex.cpp)[ 180] Unlock: (WDGCHK, 0x80537d0) unlock
03552324335: Debug (Watchdog.cpp)[ 249] start: (0x80536b0) Watchdog running...
03552324642: Debug (PosixMutex.cpp)[  94] Lock: (BUSRST, 0x8055b00) lock
03552324770: Debug (PosixMutex.cpp)[  94] Lock: (BUSRST, 0x8055b00) lock
03552324838: Debug (PosixMutex.cpp)[ 180] Unlock: (BUSRST, 0x8055b00) unlock
03552324875: Debug (PosixMutex.cpp)[  94] Lock: (ARMSTD, 0x8055b88) lock
03552324993: Debug (PosixMutex.cpp)[  94] Lock: (ARMSTD, 0x8055b88) lock
03552325036: Debug (PosixMutex.cpp)[ 180] Unlock: (ARMSTD, 0x8055b88) unlock
03552325090: Debug (PosixMutex.cpp)[  94] Lock: (ARMRT, 0x8055c10) lock
03552325186: Debug (PosixMutex.cpp)[  94] Lock: (ARMRT, 0x8055c10) lock
03552324377: Debug (PosixMutex.cpp)[ 180] Unlock: (WDGCHK, 0x80537d0) unlock
03552324917: Debug (PosixMutex.cpp)[ 180] Unlock: (BUSRST, 0x8055b00) unlock
03552325123: Debug (PosixMutex.cpp)[ 180] Unlock: (ARMSTD, 0x8055b88) unlock
03552325433: Debug (PosixMutex.cpp)[ 180] Unlock: (ARMRT, 0x8055c10) unlock
03552325642: Debug (ieee1394service.cpp)[ 331] initialize: This system supports the raw1394_read_cycle_timer call, using it.
03552325900: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.min_split_timeout_usecs
03552326037: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.min_split_timeout_usecs
03552326095: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.min_split_timeout_usecs' not found
03552326149: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03552326202: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03552326247: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03552326278: Debug (ieee1394service.cpp)[ 965] getSplitTimeoutUsecs: reading SPLIT_TIMEOUT on node 0x2...
03552327535: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC2, addr = 0x0000FFFFF0000018, length = 1
    0: 01000000 
03552327715: Debug (ieee1394service.cpp)[ 972] getSplitTimeoutUsecs:  READ HI: 0x01000000
03552328857: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC2, addr = 0x0000FFFFF000001C, length = 1
    0: 00000000 
03552329010: Debug (ieee1394service.cpp)[ 979] getSplitTimeoutUsecs:  READ LO: 0x00000000
03552329051: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03552329099: Debug (ieee1394service.cpp)[ 372] initialize: Minimum SPLIT_TIMEOUT: 1000000. Current: 1000000
03552329145: Debug (CycleTimerHelper.cpp)[ 116] Start: Start 0x8053520...
03552329188: Debug (CycleTimerHelper.cpp)[ 149] initValues: (0x8053520) Init values...
03552325712: Debug (PosixMutex.cpp)[ 180] Unlock: (ARMRT, 0x8055c10) unlock
03552329239: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03552329374: Debug (CycleTimerHelper.cpp)[ 156] initValues: Read CTR...
03552329416: Debug (CycleTimerHelper.cpp)[ 167] initValues:  read : CTR:  1240316425, local:  1249231329264164
03552329470: Debug (CycleTimerHelper.cpp)[ 173] initValues:   ctr   : 0x49EDBA09   909004297 (036s 7899cy 2569ticks)
03552329503: Debug (CycleTimerHelper.cpp)[ 179] initValues: requesting DLL re-init...
03552324125: Debug (PosixMutex.cpp)[ 180] Unlock: (WDGHBT, 0x8053748) unlock
03552333344: Debug (CycleTimerHelper.cpp)[ 308] initDLL:  (0x8053520) First run
03552333401: Debug (CycleTimerHelper.cpp)[ 310] initDLL:   DLL bandwidth: 0.500000 Hz (rel: 0.100000)
03552333476: Debug (CycleTimerHelper.cpp)[ 313] initDLL:   usecs/update: 200000, ticks/update: 4915200, m_dll_e2: 4915200.000000
03552333528: Debug (CycleTimerHelper.cpp)[ 316] initDLL:   usecs current: 1249231329268062.000000, next: 1249231329468062.000000
03552333589: Debug (CycleTimerHelper.cpp)[ 319] initDLL:   ticks current: 909100085.000000, next: 914015285.000000
03552333641: Debug (CycleTimerHelper.cpp)[ 188] initValues: ready...
03552333671: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03552333744: Debug (Watchdog.cpp)[ 281] registerThread: (0x80536b0) Adding thread 0x8055e70
03552333855: Debug (PosixMutex.cpp)[  94] Lock: (CTRHLP, 0x8055e98) lock
03552333985: Debug (PosixMutex.cpp)[  94] Lock: (CTRHLP, 0x8055e98) lock
03552334034: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRHLP, 0x8055e98) unlock
03552334093: Debug (IsoHandlerManager.cpp)[1131] setVerboseLevel: Setting verbose level to 8...
03552334148: Debug (IsoHandlerManager.cpp)[ 569] init: Initializing ISO manager 0x80534e0...
03552334276: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase
03552334384: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase
03552334449: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase' not found
03552334531: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase_xmit
03552334635: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase_xmit
03552334726: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase_xmit' not found
03552334836: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase_recv
03552334922: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase_recv
03552334984: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase_recv' not found
03552335079: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.isotask_activity_timeout_usecs
03552335176: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.isotask_activity_timeout_usecs
03552335230: Debug (Configuration.cpp)[ 268] getValueForSetting: path 'ieee1394.isomanager.isotask_activity_timeout_usecs' not found
03552335275: Debug (IsoHandlerManager.cpp)[ 590] init: Create iso thread for 0x80534e0 transmit...
03552335326: Debug (IsoHandlerManager.cpp)[ 445] setVerboseLevel: Setting verbose level to 8...
03552335379: Debug (Thread.h)[ 124] setVerboseLevel: (ISOXMT) Setting verbose level to 8...
03552335412: Debug (IsoHandlerManager.cpp)[ 609] init: Create iso thread for 0x80534e0 receive...
03552335463: Debug (IsoHandlerManager.cpp)[ 445] setVerboseLevel: Setting verbose level to 8...
03552335505: Debug (Thread.h)[ 124] setVerboseLevel: (ISORCV) Setting verbose level to 8...
03552335547: Debug (Watchdog.cpp)[ 281] registerThread: (0x80536b0) Adding thread 0x80560c0
03552335610: Debug (Watchdog.cpp)[ 281] registerThread: (0x80536b0) Adding thread 0x8056230
03552335662: Debug (PosixThread.cpp)[ 157] Start: (ISOXMT) Create non RT thread 0x80560c0
03552335708: Debug (PosixMutex.cpp)[  94] Lock: (ISOXMT, 0x80560e8) lock
03552335826: Debug (PosixMutex.cpp)[  94] Lock: (ISOXMT, 0x80560e8) lock
03552335874: Debug (PosixMutex.cpp)[ 180] Unlock: (ISOXMT, 0x80560e8) unlock
03552335919: Debug (PosixThread.cpp)[ 157] Start: (ISORCV) Create non RT thread 0x8056230
03552335988: Debug (PosixMutex.cpp)[  94] Lock: (ISORCV, 0x8056258) lock
03552336089: Debug (PosixMutex.cpp)[  94] Lock: (ISORCV, 0x8056258) lock
03552336134: Debug (PosixMutex.cpp)[ 180] Unlock: (ISORCV, 0x8056258) unlock
03552336178: Debug (ieee1394service.cpp)[ 422] setThreadParameters: Switching IsoManager to (rt=0, prio=1)
03552336241: Debug (IsoHandlerManager.cpp)[ 528] setThreadParameters: (0x80534e0) switch to: (rt=0, prio=1)...
03552336370: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase
03552336474: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase
03552336530: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase' not found
03552336622: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase_xmit
03552336725: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase_xmit
03552336768: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase_xmit' not found
03552336869: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase_recv
03552336966: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase_recv
03552337022: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase_recv' not found
03552337062: Debug (PosixThread.cpp)[ 245] DropRealTime: (ISOXMT, 0x80560c0) Drop realtime
03552337151: Debug (PosixThread.cpp)[ 245] DropRealTime: (ISORCV, 0x8056230) Drop realtime
03552337199: Debug (ieee1394service.cpp)[ 428] setThreadParameters: Switching CycleTimerHelper to (rt=0, prio=1)
03552335970: Debug (PosixThread.cpp)[  78] ThreadHandler: (ISOXMT) ThreadHandler: start 0x80560c0
03552337336: Debug (PosixMutex.cpp)[ 180] Unlock: (ISOXMT, 0x80560e8) unlock
03552337387: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552334127: Debug (CycleTimerHelper.cpp)[ 195] Init: Initialize 0x8053520...
03552337526: Debug (ieee1394service.cpp)[1224] addBusResetHandler: Adding busreset handler (0x80563d8)
03552337633: Debug (PosixThread.cpp)[  78] ThreadHandler: (CTRHLP) ThreadHandler: start 0x8055e70
03552337682: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRHLP, 0x8055e98) unlock
03552337726: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03552337776: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03552337838: Debug (CycleTimerHelper.cpp)[ 393] Execute: (0x8053520) have to retry CTR read, diff unrealistic: diff: 909211085, max: +/- 3072 (try: 10) 0
03552337891: Debug (CycleTimerHelper.cpp)[ 231] setThreadParameters: (0x8053520) switch to: (rt=0, prio=1)...
03552337931: Debug (PosixThread.cpp)[ 245] DropRealTime: (CTRHLP, 0x8055e70) Drop realtime
03552337990: Debug (ieee1394service.cpp)[1612] setThreadParameters: (0x8055bc8) switch to: (rt=0, prio=1)...
03552338023: Debug (PosixThread.cpp)[ 245] DropRealTime: (ARMRT, 0x8055be8) Drop realtime
03552338090: Debug (ieee1394service.cpp)[1224] addBusResetHandler: Adding busreset handler (0x80563f8)
03552338141: Debug (Element.cpp)[ 129] setVerboseLevel: Setting verbose level to 8...
03552338187: Debug (StreamProcessorManager.cpp)[1491] setVerboseLevel: Setting verbose level to 8...
03552338242: Debug (Thread.h)[ 124] setVerboseLevel: (ISOXMT) Setting verbose level to 8...
03552338286: Debug (IsoHandlerManager.cpp)[ 445] setVerboseLevel: Setting verbose level to 8...
03552338326: Debug (Thread.h)[ 124] setVerboseLevel: (ISORCV) Setting verbose level to 8...
03552338365: Debug (IsoHandlerManager.cpp)[ 445] setVerboseLevel: Setting verbose level to 8...
03552338394: Debug (IsoHandlerManager.cpp)[1131] setVerboseLevel: Setting verbose level to 8...
03552338436: Debug (ieee1394service.cpp)[1513] setVerboseLevel: Setting verbose level to 8...
03552338480: Debug (devicemanager.cpp)[1165] setVerboseLevel: Setting verbose level to 8...
03552338529: Debug (devicemanager.cpp)[ 358] discover: Starting discovery...
03552338613: Debug (Element.cpp)[ 129] setVerboseLevel: Setting verbose level to 8...
03552338661: Debug (StreamProcessorManager.cpp)[1491] setVerboseLevel: Setting verbose level to 8...
03552338708: Debug (Thread.h)[ 124] setVerboseLevel: (ISOXMT) Setting verbose level to 8...
03552338749: Debug (IsoHandlerManager.cpp)[ 445] setVerboseLevel: Setting verbose level to 8...
03552338783: Debug (Thread.h)[ 124] setVerboseLevel: (ISORCV) Setting verbose level to 8...
03552338832: Debug (IsoHandlerManager.cpp)[ 445] setVerboseLevel: Setting verbose level to 8...
03552338864: Debug (IsoHandlerManager.cpp)[1131] setVerboseLevel: Setting verbose level to 8...
03552338902: Debug (ieee1394service.cpp)[1513] setVerboseLevel: Setting verbose level to 8...
03552338936: Debug (devicemanager.cpp)[1165] setVerboseLevel: Setting verbose level to 8...
03552339010: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03552339054: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03552339107: Debug (devicemanager.cpp)[ 385] discover: Probing node 0...
03552339138: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03552339177: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03552339288: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03552341280: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03552341386: Debug (CycleTimerHelper.cpp)[ 308] initDLL:  (0x8053520) First run
03552341437: Debug (CycleTimerHelper.cpp)[ 310] initDLL:   DLL bandwidth: 0.500000 Hz (rel: 0.100000)
03552341508: Debug (CycleTimerHelper.cpp)[ 313] initDLL:   usecs/update: 200000, ticks/update: 4915200, m_dll_e2: 4915200.000000
03552341578: Debug (CycleTimerHelper.cpp)[ 316] initDLL:   usecs current: 1249231329276131.000000, next: 1249231329476131.000000
03552341659: Debug (CycleTimerHelper.cpp)[ 319] initDLL:   ticks current: 909298395.000000, next: 914213595.000000
03552341740: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 0909307165 - DLL 0909307168 = -000000003 (lead)
03552341781: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03552341848: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03552341890: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231329476131/1249231329476131.000000 (now: 1249231329276639, diff=199492) ...
03552336224: Debug (PosixThread.cpp)[  78] ThreadHandler: (ISORCV) ThreadHandler: start 0x8056230
03552342002: Debug (PosixMutex.cpp)[ 180] Unlock: (ISORCV, 0x8056258) unlock
03552342046: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552349263: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552353262: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552361268: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552365263: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552373261: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552377265: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552385264: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552389274: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552397325: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552401265: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552409266: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552413263: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552421262: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552425264: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552433264: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552437265: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552445266: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552449266: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552457266: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552461265: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552469264: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552473266: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552481268: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552485267: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552493268: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552497268: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552505266: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552509267: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552517266: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552521267: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552529268: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552533268: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552541269: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552545273: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03552545321: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03552545377: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03552545450: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 0914313765 - DLL 0914313549 = 0000000216 (lag)
03552545530: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03552545579: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03552545626: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231329676131/1249231329676131.000000 (now: 1249231329480375, diff=195756) ...
03552545703: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552553269: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552557269: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552565268: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552569269: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552577271: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552581269: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552589269: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552593270: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552601269: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552605271: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552613269: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552617271: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552625272: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552629271: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552637281: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552641272: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552649271: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552653272: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552661271: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552665272: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552673273: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552677273: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552685272: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552689273: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552697273: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552701275: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552709274: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552713274: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552721274: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552725275: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552733274: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552737275: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552745278: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03552745323: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03552745376: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03552745418: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 0919228408 - DLL 0919228161 = 0000000247 (lag)
03552745473: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03552745506: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03552745562: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231329876131/1249231329876131.000000 (now: 1249231329680311, diff=195820) ...
03552745623: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552749280: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552757277: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552761277: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552769277: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552773281: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552781275: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552785316: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552793276: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552797277: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552805276: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552809278: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552817278: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552821279: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552829277: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552833281: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552841278: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552845279: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552853278: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552857280: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552865279: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552869280: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552877279: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552881282: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552889280: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552893281: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552901279: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552905283: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552913281: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552917282: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552925281: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552929284: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552937283: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552941283: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552945297: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03552945342: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03552945386: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03552945447: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 0924144552 - DLL 0924144413 = 0000000139 (lag)
03552945484: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03552945525: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03552945572: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231330076131/1249231330076131.000000 (now: 1249231329880322, diff=195809) ...
03552949297: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552953284: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552961285: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552965283: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552973283: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552977295: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552985294: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03552989295: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03552997292: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553001296: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553009294: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553013297: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553021295: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553025295: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553033293: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553037295: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553045294: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553049297: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553057296: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553061298: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553069295: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553073296: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553081297: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553085296: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553093296: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553097297: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553105297: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553109299: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553117296: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553121300: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553129297: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553133307: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553141298: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553145304: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03553145347: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03553145390: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03553145454: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 0929060149 - DLL 0929060112 = 0000000037 (lag)
03553145492: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03553145544: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03553145582: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231330276131/1249231330276131.000000 (now: 1249231330080331, diff=195800) ...
03553145650: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553153300: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553157301: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553165300: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553169300: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553177299: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553181300: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553189299: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553193300: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553201301: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553205303: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553213299: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553217303: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553225300: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553229303: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553237298: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553241300: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553249300: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553253300: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553261298: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553265299: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553273298: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553277298: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553285297: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553289301: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553297299: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553301300: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553309297: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553313297: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553321298: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553325297: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553333294: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553337296: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553345310: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03553345355: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03553345407: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03553345459: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 0933975676 - DLL 0933975706 = -000000030 (lead)
03553345496: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03553345548: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03553345586: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231330476131/1249231330476131.000000 (now: 1249231330280334, diff=195797) ...
03553345665: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553345715: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC0, addr = 0x0000FFFFF0000400, length = 1
03553345764: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03553349304: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553349359: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03553357308: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553361307: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553369297: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553373299: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553381307: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553385301: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553393297: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553397353: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553405299: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553409301: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553417298: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553421300: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553429298: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553433304: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553441301: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553445302: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553453339: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553457302: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553465299: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553469302: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553477301: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553481302: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553489301: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553493303: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553501301: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553505305: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553513301: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553517304: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553525302: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553529304: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553537305: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553541306: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553545309: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03553545354: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03553545409: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03553545464: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 0938891218 - DLL 0938891262 = -000000044 (lead)
03553545502: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03553545554: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03553545592: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231330676131/1249231330676131.000000 (now: 1249231330480341, diff=195790) ...
03553549308: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553553308: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553561304: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553565305: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553573304: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553577305: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553585304: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553589307: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553597305: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553601306: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553609305: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553613307: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553621308: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553625307: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553633306: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553637310: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553645306: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553649307: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553657307: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553661308: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553669310: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553673309: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553681308: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553685310: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553693310: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553697309: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553705308: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553709309: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553717309: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553721310: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553729309: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553733313: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553741311: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553745316: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03553745360: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03553745415: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03553745465: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 0943806669 - DLL 0943806731 = -000000062 (lead)
03553745512: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03553745555: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03553745592: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231330876131/1249231330876131.000000 (now: 1249231330680341, diff=195790) ...
03553745683: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553753312: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553757312: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553765310: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553769312: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553777311: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553781314: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553789317: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553793314: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553801312: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553805314: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553813312: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553817314: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553825312: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553829315: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553837315: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553841315: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553849313: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553853317: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553861316: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553865316: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553873314: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553877327: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553885317: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553889316: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553897315: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553901319: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553909318: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553913318: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553921316: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553925319: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553933316: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553937318: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553945322: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03553945366: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03553945420: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03553945472: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 0948722250 - DLL 0948722275 = -000000025 (lead)
03553945518: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03553945559: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03553945597: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231331076131/1249231331076131.000000 (now: 1249231330880346, diff=195785) ...
03553945682: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553949321: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553957318: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553961319: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553969318: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553973320: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553981318: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553985320: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03553993318: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03553997320: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554005319: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554009320: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554017319: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554021322: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554029320: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554033321: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554041322: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554045322: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554053321: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554057322: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554065322: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554069324: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554077322: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554081323: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554089322: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554093324: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554101323: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554105324: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554113322: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554117442: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554125337: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554129326: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554137326: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554141325: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554145331: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03554145376: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03554145430: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03554145473: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 0953637696 - DLL 0953637706 = -000000010 (lead)
03554145529: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03554145564: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03554145620: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231331276131/1249231331276131.000000 (now: 1249231331080369, diff=195762) ...
03554149329: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554153329: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554161325: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554165328: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554173325: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554177327: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554185328: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554189327: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554197326: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554201327: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554209326: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554213329: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554221327: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554225329: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554233327: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554237329: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554245327: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554249329: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554257328: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554261331: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554269329: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554273330: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554281329: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554285330: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554293329: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554297331: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554305330: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554309334: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554317330: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554321334: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554329330: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554333338: Debug (Watchdog.cpp)[ 119] Execute: (0x80536e8) watchdog 0x80536b0 hartbeat
03554333412: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554341331: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554345335: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03554345390: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03554345471: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03554345536: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 0958554668 - DLL 0958554663 = 0000000005 (lag)
03554345572: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03554345623: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03554345660: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231331476131/1249231331476131.000000 (now: 1249231331280409, diff=195722) ...
03554345742: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554353336: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554357363: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC0, addr = 0x0000FFFFF0000400, length = 1
03554357422: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03554357406: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554361383: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03554365360: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554373345: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554377335: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554385334: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554389335: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554397393: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554401337: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554409336: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554413335: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554421334: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554425338: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554433335: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554437336: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554445335: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554449337: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554457337: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554461339: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554469338: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554473341: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554481338: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554485338: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554493336: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554497340: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554505338: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554509338: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554517338: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554521350: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554529339: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554533349: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554541339: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554545357: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03554545392: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03554545448: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03554545503: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 0963469265 - DLL 0963469269 = -000000004 (lead)
03554545551: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03554545628: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03554545677: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231331676131/1249231331676131.000000 (now: 1249231331480426, diff=195705) ...
03554545752: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554553351: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554557349: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554565351: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554569351: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554577349: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554581350: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554589349: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554593353: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554601354: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554605351: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554613351: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554617352: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554625351: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554629352: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554637351: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554641355: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554649355: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554653352: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554661351: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554665353: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554673352: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554677353: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554685353: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554689357: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554697354: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554701356: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554709353: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554713357: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554721356: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554725355: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554733357: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554737356: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554745360: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03554745396: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03554745452: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03554745504: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 0968384728 - DLL 0968384730 = -000000002 (lead)
03554745549: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03554745592: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03554745638: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231331876131/1249231331876131.000000 (now: 1249231331680387, diff=195744) ...
03554745701: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554749360: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554757357: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554761358: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554769356: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554773356: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554781354: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554785387: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554793357: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554797357: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554805355: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554809355: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554817353: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554821354: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554829353: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554833354: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554841354: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554845355: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554853353: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554857355: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554865352: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554869363: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554877351: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554881355: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554889351: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554893353: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554901352: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554905353: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554913351: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554917353: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554925352: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554929356: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554937356: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554941354: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554945356: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03554945401: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03554945445: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03554945505: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 0973300160 - DLL 0973300156 = 0000000004 (lag)
03554945540: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03554945591: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03554945627: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231332076131/1249231332076131.000000 (now: 1249231331880376, diff=195755) ...
03554949359: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554953355: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554961354: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554965355: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554973354: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554977357: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554985357: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03554989355: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03554997355: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555001360: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555009355: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555013356: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555021356: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555025358: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555033359: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555037357: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555045356: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555049360: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555057357: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555061358: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555069358: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555073358: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555081359: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555085358: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555093358: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555097359: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555105358: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555109359: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555117375: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555121362: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555129360: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555133360: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555141360: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555145365: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03555145408: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03555145461: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03555145511: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 0978215741 - DLL 0978215748 = -000000007 (lead)
03555145547: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03555145599: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03555145635: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231332276131/1249231332276131.000000 (now: 1249231332080384, diff=195747) ...
03555145715: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555153361: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555157362: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555165361: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555169362: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555177362: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555181362: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555189361: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555193363: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555201361: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555205364: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555213362: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555217364: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555225365: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555229364: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555237363: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555241365: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555249363: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555253365: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555261364: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555265365: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555273365: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555277366: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555285366: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555289367: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555297365: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555301367: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555309366: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555313379: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555321369: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555325368: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555333367: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555337368: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555345372: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03555345419: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03555345477: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03555345529: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 0983131594 - DLL 0983131607 = -000000013 (lead)
03555345578: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03555345619: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03555345658: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231332476131/1249231332476131.000000 (now: 1249231332280407, diff=195724) ...
03555345744: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555349372: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555357368: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555361371: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555369388: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC0, addr = 0x0000FFFFF0000400, length = 1
03555369459: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03555373375: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555369441: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555373469: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03555385381: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555385490: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555397423: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555397498: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555409372: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555409423: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555421374: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555421438: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555433375: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555433436: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555445373: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555445438: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555457373: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555457436: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555469377: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555469447: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555481377: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555481444: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555493374: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555493434: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555505374: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555505437: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555517377: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555517439: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555529378: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555529436: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555541375: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555541436: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555545382: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03555545437: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03555545484: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03555545558: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 0988047485 - DLL 0988047486 = -000000001 (lead)
03555545597: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03555545640: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03555545687: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231332676131/1249231332676131.000000 (now: 1249231332480436, diff=195695) ...
03555553379: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555553432: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555565384: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555565453: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555577377: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555577430: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555589377: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555589429: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555601378: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555601431: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555613392: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555613445: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555625378: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555625431: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555637379: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555637432: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555649380: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555649434: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555661381: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555661434: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555673380: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555673466: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555685383: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555685435: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555697381: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555697432: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555709383: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555709435: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555721382: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555721434: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555733383: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555733437: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555745388: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03555745434: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03555745490: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03555745531: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 0992962489 - DLL 0992962489 = 0000000000 (lead)
03555745588: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03555745621: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03555745676: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231332876131/1249231332876131.000000 (now: 1249231332680425, diff=195706) ...
03555745740: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555745811: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555757385: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555757446: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555769384: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555769447: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555781386: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555781447: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555793387: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555793456: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555805387: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555805448: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555817386: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555817445: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555829386: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555829446: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555841386: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555841446: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555853396: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555853486: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555865390: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555865452: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555877387: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555877450: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555889389: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555889451: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555901393: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555901455: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555913390: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555913455: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555925389: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555925448: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555937389: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555937450: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555945394: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03555945449: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03555945495: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03555945556: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 0997878495 - DLL 0997878495 = 0000000000 (lead)
03555945593: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03555945635: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03555945683: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231333076131/1249231333076131.000000 (now: 1249231332880432, diff=195699) ...
03555949397: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555949451: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555961393: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555961444: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555973390: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555973442: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555985391: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555985441: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03555997395: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03555997447: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556009392: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556009444: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556021392: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556021444: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556033395: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556033447: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556045395: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556045447: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556057393: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556057444: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556069395: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556069448: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556081395: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556081445: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556093405: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556093446: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556105405: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556105447: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556117488: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556117557: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556129409: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556129451: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556141408: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556141455: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556145411: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03556145448: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03556145500: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03556145552: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1002793848 - DLL 1002793851 = -000000003 (lead)
03556145601: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03556145635: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03556145692: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231333276131/1249231333276131.000000 (now: 1249231333080440, diff=195691) ...
03556153411: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556153466: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556165407: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556165460: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556177408: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556177458: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556189409: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556189458: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556201410: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556201463: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556213408: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556213459: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556225408: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556225458: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556237413: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556237464: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556249410: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556249462: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556261411: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556261463: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556273411: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556273461: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556285415: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556285466: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556297411: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556297464: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556309412: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556309463: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556321412: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556321461: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556325425: Debug (Watchdog.cpp)[  65] Execute: (0x8053770) watchdog 0x80536b0 still alive
03556333415: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556333462: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556337415: Debug (Watchdog.cpp)[ 119] Execute: (0x80536e8) watchdog 0x80536b0 hartbeat
03556341416: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03556341461: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03556341504: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03556341604: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1007612215 - DLL 1007612222 = -000000007 (lead)
03556341654: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03556341697: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03556341735: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231333476131/1249231333476131.000000 (now: 1249231333276484, diff=199647) ...
03556345421: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556345468: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556357424: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556357467: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556369411: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556369455: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556381430: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC0, addr = 0x0000FFFFF0000400, length = 1
03556381505: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03556381474: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556381490: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556385484: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03556397466: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556397580: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556409411: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556409464: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556421409: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556421457: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556433412: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556433463: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556445408: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556445459: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556457409: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556457459: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556469408: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556469461: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556481410: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556481453: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556493412: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556493462: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556505410: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556505452: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556517410: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556517452: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556529412: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556529454: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556541417: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03556541453: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03556541499: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03556541553: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1012526386 - DLL 1012526414 = -000000028 (lead)
03556541590: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03556541622: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03556541670: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231333676131/1249231333676131.000000 (now: 1249231333476419, diff=199712) ...
03556541783: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556541841: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556553413: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556553453: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556565412: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556565454: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556577459: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556577527: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556589415: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556589457: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556601413: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556601457: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556613416: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556613459: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556625416: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556625458: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556637414: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556637455: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556649415: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556649458: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556661416: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556661457: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556673417: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556673458: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556685416: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556685458: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556697417: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556697460: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556709417: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556709459: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556721418: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556721458: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556733418: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556733460: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556741421: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03556741456: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03556741512: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03556741554: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1017441815 - DLL 1017441834 = -000000019 (lead)
03556741589: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03556741631: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03556741668: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231333876131/1249231333876131.000000 (now: 1249231333676417, diff=199714) ...
03556745424: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556745467: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556757418: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556757458: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556769422: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556769467: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556781420: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556781463: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556793421: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556793472: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556805420: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556805461: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556817422: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556817463: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556829421: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556829463: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556841424: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556841466: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556853431: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556853472: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556865424: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556865466: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556877423: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556877465: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556889423: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556889464: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556901424: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556901465: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556913426: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556913467: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556925425: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556925466: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556937426: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556937467: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556941429: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03556941464: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03556941518: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03556941561: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1022357416 - DLL 1022357420 = -000000004 (lead)
03556941596: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03556941639: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03556941676: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231334076131/1249231334076131.000000 (now: 1249231333876425, diff=199706) ...
03556949430: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556949473: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556961430: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556961471: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556973426: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556973467: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556985427: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556985468: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03556997429: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03556997477: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557009430: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557009475: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557021428: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557021470: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557033432: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557033492: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557045429: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557045473: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557057434: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557057476: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557069430: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557069473: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557081430: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557081471: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557093431: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557093472: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557105432: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557105475: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557117432: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557117475: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557129432: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557129474: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557141437: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03557141473: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03557141527: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03557141569: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1027273033 - DLL 1027273017 = 0000000016 (lag)
03557141614: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03557141647: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03557141684: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231334276131/1249231334276131.000000 (now: 1249231334076433, diff=199698) ...
03557141757: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557141797: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557153435: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557153485: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557165434: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557165485: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557177436: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557177487: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557189436: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557189487: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557201436: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557201485: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557213437: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557213487: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557225436: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557225519: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557237436: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557237488: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557249438: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557249490: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557261439: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557261489: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557273439: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557273490: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557285438: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557285487: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557297439: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557297489: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557309439: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557309489: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557321439: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557321489: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557333439: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557333491: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557341442: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03557341488: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03557341531: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03557341573: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1032188553 - DLL 1032188533 = 0000000020 (lag)
03557341620: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03557341652: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03557341689: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231334476131/1249231334476131.000000 (now: 1249231334276438, diff=199693) ...
03557345446: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557345500: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557357443: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557357495: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557369440: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557369492: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557381441: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557381493: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557393460: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC0, addr = 0x0000FFFFF0000400, length = 1
03557393530: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03557393570: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557393513: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557401452: Error (configrom.cpp)[ 150] initialize: Could not parse config rom of node 0 on port 0
03557401542: Debug (devicemanager.cpp)[ 402] discover: Could not read config rom from device (node id 0). Skip device discovering for this node
03557401586: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03557401633: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03557401664: Debug (devicemanager.cpp)[ 385] discover: Probing node 1...
03557401696: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03557401738: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03557401851: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03557403009: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
03557403102: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03557405454: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03557406524: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
03557406615: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03557406665: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557409456: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557409527: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03557410642: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
03557410734: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03557413454: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03557414608: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
03557414692: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03557417458: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557417534: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03557418665: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
03557418748: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03557421456: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557425446: Error (configrom.cpp)[ 150] initialize: Could not parse config rom of node 1 on port 0
03557425499: Debug (devicemanager.cpp)[ 402] discover: Could not read config rom from device (node id 1). Skip device discovering for this node
03557425536: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03557425569: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03557425611: Debug (devicemanager.cpp)[ 385] discover: Probing node 2...
03557425642: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03557425673: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03557425703: Debug (devicemanager.cpp)[ 388] discover: Skipping local node (2)...
03557425744: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03557425775: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03557425822: Debug (PosixMutex.cpp)[  94] Lock: (DEVLST, 0x80525d8) lock
03557425900: Debug (DeviceStringParser.cpp)[ 376] show: DeviceStringParser: 0x8052778
03557426006: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03557426047: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03557426080: Debug (devicemanager.cpp)[ 560] discover: Probing node 0...
03557426120: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03557426152: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03557426227: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03557429461: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557433448: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557441442: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557445443: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557453442: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557457443: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557465443: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557469444: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557477443: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557481444: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557489445: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557493445: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557501444: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557505445: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557513444: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557517445: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557525447: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557529481: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557537445: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557541452: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03557541498: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03557541547: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03557541601: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1037104650 - DLL 1037104644 = 0000000006 (lag)
03557541638: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03557541671: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03557541718: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231334676131/1249231334676131.000000 (now: 1249231334476457, diff=199674) ...
03557541784: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557549447: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557553446: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557561446: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557565447: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557573447: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557577449: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557585448: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557589448: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557597470: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557601448: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557609448: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557613451: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557621448: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557625450: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557633448: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557637460: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557645449: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557649450: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557657450: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557661461: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557669461: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557673461: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557681459: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557685463: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557693460: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557697461: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557705460: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557709463: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557717461: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557721468: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557729461: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557733469: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557741467: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03557741505: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03557741551: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03557741604: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1042020155 - DLL 1042020147 = 0000000008 (lag)
03557741641: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03557741674: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03557741721: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231334876131/1249231334876131.000000 (now: 1249231334676470, diff=199661) ...
03557741787: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557745469: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557753462: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557757466: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557765462: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557769469: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557777463: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557781467: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557789468: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557793465: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557801464: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557805466: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557813464: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557817465: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557825465: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557829468: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557837468: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557841467: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557849465: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557853467: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557861469: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557865467: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557873467: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557877467: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557885466: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557889470: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557897466: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557901469: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557909468: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557913466: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557921468: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557925466: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557933465: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557937466: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557941470: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03557941506: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03557941592: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03557941639: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1046936425 - DLL 1046936434 = -000000009 (lead)
03557941674: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03557941718: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03557941755: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231335076131/1249231335076131.000000 (now: 1249231334876504, diff=199627) ...
03557945470: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557949468: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557957466: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557961466: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557969463: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557973464: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557981462: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557985463: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03557993462: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03557997467: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558005462: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558009465: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558017462: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558021465: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558029463: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558033463: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558041463: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558045467: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558053464: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558057465: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558065464: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558069477: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558077464: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558081466: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558089465: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558093479: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558101465: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558105467: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558113465: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558117542: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558125467: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558129468: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558137467: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558141474: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03558141510: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03558141565: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03558141608: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1051851080 - DLL 1051851091 = -000000011 (lead)
03558141644: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03558141677: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03558141724: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231335276131/1249231335276131.000000 (now: 1249231335076473, diff=199658) ...
03558141830: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558149469: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558153471: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558161467: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558165468: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558173468: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558177469: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558185468: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558189470: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558197469: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558201470: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558209471: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558213471: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558221472: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558225471: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558233470: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558237474: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558245471: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558249472: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558257471: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558261472: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558269474: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558273473: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558281472: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558285473: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558293472: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558297473: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558305473: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558309473: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558317473: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558321475: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558329473: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558333475: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558337479: Debug (Watchdog.cpp)[ 119] Execute: (0x80536e8) watchdog 0x80536b0 hartbeat
03558341492: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03558341529: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03558341583: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03558341626: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1056766960 - DLL 1056766980 = -000000020 (lead)
03558341663: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03558341706: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03558341743: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231335476131/1249231335476131.000000 (now: 1249231335276492, diff=199639) ...
03558341815: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558345479: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558353475: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558357476: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558365475: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558369477: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558377475: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558381476: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558389476: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558393478: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558401479: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558405478: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558413476: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558417478: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558425477: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558429478: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558433495: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC0, addr = 0x0000FFFFF0000400, length = 1
03558433538: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03558437483: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03558438587: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558441488: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558449478: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558453479: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558461478: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558465480: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558473478: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558477480: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558485483: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558489482: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558497479: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558501481: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558509479: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558513481: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558521480: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558525482: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558533482: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558537483: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558541487: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03558541523: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03558541580: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03558541623: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1061682291 - DLL 1061682292 = -000000001 (lead)
03558541661: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03558541704: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03558541743: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231335676131/1249231335676131.000000 (now: 1249231335476490, diff=199641) ...
03558545489: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558549483: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558557483: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558561483: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558569482: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558573485: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558581485: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558585485: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558593483: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558597484: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558605485: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558609484: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558617484: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558621485: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558629485: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558633485: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558641488: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558645487: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558653487: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558657486: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558665485: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558669489: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558677487: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558681488: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558689486: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558693487: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558701489: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558705488: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558713487: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558717488: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558725489: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558729489: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558737488: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558741493: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03558741538: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03558741586: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03558741629: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1066597866 - DLL 1066597841 = 0000000025 (lag)
03558741675: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03558741707: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03558741744: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231335876131/1249231335876131.000000 (now: 1249231335676491, diff=199640) ...
03558741820: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558749490: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558753490: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558761488: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558765490: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558773493: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558777491: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558785522: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558789494: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558797490: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558801494: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558809490: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558813495: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558821493: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558825492: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558833491: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558837503: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558845492: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558849493: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558857492: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558861497: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558869494: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558873494: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558881492: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558885495: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558893493: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558897495: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558905494: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558909496: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558917496: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558921496: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558929495: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558933496: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558941498: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03558941542: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03558941589: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03558941632: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1071513355 - DLL 1071513330 = 0000000025 (lag)
03558941677: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03558941709: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03558941746: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231336076131/1249231336076131.000000 (now: 1249231335876493, diff=199638) ...
03558941821: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558945500: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558953496: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558957497: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558965498: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558969498: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558977496: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558981497: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03558989497: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03558993498: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559001499: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559005499: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559013499: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559017499: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559025498: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559029499: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559037499: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559041500: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559049500: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559053501: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559061501: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559065501: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559073500: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559077502: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559085511: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559089501: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559097500: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559101502: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559109503: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559113503: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559121507: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559125504: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559133503: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559137504: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559141508: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03559141551: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03559141597: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03559141651: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1076429231 - DLL 1076429232 = -000000001 (lead)
03559141688: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03559141719: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03559141758: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231336276131/1249231336276131.000000 (now: 1249231336076505, diff=199626) ...
03559145509: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559149505: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559157505: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559161504: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559169503: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559173507: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559181505: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559185506: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559193504: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559197506: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559205506: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559209517: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559217505: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559221516: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559229505: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559233516: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559241515: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559245516: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559253516: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559257517: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559265516: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559269519: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559277517: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559281520: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559289518: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559293519: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559301521: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559305518: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559313518: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559317519: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559325518: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559329519: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559337519: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559341522: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03559341556: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03559341602: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03559341656: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1081344777 - DLL 1081344781 = -000000004 (lead)
03559341691: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03559341722: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03559341770: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231336476131/1249231336476131.000000 (now: 1249231336276518, diff=199613) ...
03559341833: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559349522: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559353521: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559361522: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559365521: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559373520: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559377521: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559385520: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559389523: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559397575: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559401524: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559409523: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559413522: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559421523: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559425523: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559433522: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559437523: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559445539: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC0, addr = 0x0000FFFFF0000400, length = 1
03559445582: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03559445637: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559449526: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559449572: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03559457532: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559461528: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559469522: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559473524: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559481520: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559485523: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559493521: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559497526: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559505519: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559509522: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559517520: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559521521: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559529518: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559533521: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559541523: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03559541558: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03559541605: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03559541661: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1086260312 - DLL 1086260324 = -000000012 (lead)
03559541698: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03559541729: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03559541778: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231336676131/1249231336676131.000000 (now: 1249231336476525, diff=199606) ...
03559541841: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559545525: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559553547: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559557523: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559565520: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559569518: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559577519: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559581534: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559589518: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559593523: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559601520: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559605520: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559613519: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559617522: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559625520: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559629521: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559637520: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559641526: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559649521: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559653522: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559661521: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559665522: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559673521: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559677524: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559685522: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559689524: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559697522: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559701523: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559709522: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559713524: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559721523: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559725528: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559733524: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559737527: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559741528: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03559741563: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03559741620: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03559741665: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1091175838 - DLL 1091175844 = -000000006 (lead)
03559741701: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03559741743: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03559741782: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231336876131/1249231336876131.000000 (now: 1249231336676529, diff=199602) ...
03559745529: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559749526: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559757524: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559761525: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559769527: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559773526: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559781525: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559785558: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559793528: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559797527: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559805525: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559809527: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559817528: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559821528: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559829537: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559833530: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559841527: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559845529: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559853527: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559857529: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559865530: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559869530: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559877528: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559881533: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559889529: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559893531: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559901530: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559905530: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559913532: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559917531: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559925530: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559929535: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559937530: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559941536: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03559941570: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03559941624: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03559941702: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1096092164 - DLL 1096092178 = -000000014 (lead)
03559941753: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03559941784: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03559941822: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231337076131/1249231337076131.000000 (now: 1249231336876569, diff=199562) ...
03559941895: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559949533: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559953533: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559961531: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559965533: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559973532: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559977535: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559985532: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03559989534: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03559997533: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560001536: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560009533: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560013537: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560021534: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560025536: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560033534: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560037536: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560045537: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560049536: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560057535: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560061537: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560069538: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560073538: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560081536: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560085539: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560093536: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560097538: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560105536: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560109538: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560117627: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560121543: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560129540: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560133539: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560141541: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03560141575: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03560141630: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03560141673: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1101006877 - DLL 1101006867 = 0000000010 (lag)
03560141708: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03560141750: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03560141789: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231337276131/1249231337276131.000000 (now: 1249231337076536, diff=199595) ...
03560141894: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560145545: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560153538: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560157540: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560165541: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560169541: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560177539: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560181542: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560189539: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560193541: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560201540: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560205542: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560213541: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560217543: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560225541: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560229544: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560237541: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560241543: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560249542: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560253543: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560261544: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560265545: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560273542: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560277544: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560285545: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560289544: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560297544: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560301547: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560309544: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560313547: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560321550: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560325562: Debug (Watchdog.cpp)[  65] Execute: (0x8053770) watchdog 0x80536b0 still alive
03560325625: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560333545: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560337549: Debug (Watchdog.cpp)[ 119] Execute: (0x80536e8) watchdog 0x80536b0 hartbeat
03560337604: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560341550: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03560341593: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03560341643: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03560341686: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1105922615 - DLL 1105922614 = 0000000001 (lag)
03560341731: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03560341766: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03560341805: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231337476131/1249231337476131.000000 (now: 1249231337276552, diff=199579) ...
03560345551: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560349548: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560357546: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560361555: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560369546: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560373547: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560381547: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560385548: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560393547: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560397611: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560405547: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560409551: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560417548: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560421549: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560429548: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560433550: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560441548: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560445550: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560453549: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560457569: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC0, addr = 0x0000FFFFF0000400, length = 1
03560457641: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03560457623: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560461596: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03560465568: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560473553: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560477552: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560485550: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560489551: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560497551: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560501552: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560509553: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560513553: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560521552: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560525553: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560533553: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560537554: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560541558: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03560541601: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03560541651: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03560541696: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1110838267 - DLL 1110838280 = -000000013 (lead)
03560541742: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03560541773: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03560541810: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231337676131/1249231337676131.000000 (now: 1249231337476557, diff=199574) ...
03560545559: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560549556: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560557555: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560561556: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560569555: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560573568: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560581555: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560585556: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560593557: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560597558: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560605556: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560609556: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560617555: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560621556: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560629556: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560633557: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560641556: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560645558: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560653558: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560657561: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560665557: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560669560: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560677557: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560681559: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560689558: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560693559: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560701560: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560705559: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560713559: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560717562: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560725561: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560729561: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560737559: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560741576: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03560741611: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03560741658: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03560741711: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1115754065 - DLL 1115754073 = -000000008 (lead)
03560741747: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03560741778: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03560741826: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231337876131/1249231337876131.000000 (now: 1249231337676563, diff=199568) ...
03560741892: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560749572: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560753572: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560761561: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560765562: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560773561: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560777571: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560785600: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560789572: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560797572: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560801574: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560809571: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560813575: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560821582: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560825574: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560833572: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560837575: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560845574: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560849576: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560857572: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560861580: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560869573: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560873576: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560881576: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560885576: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560893575: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560897576: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560905574: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560909576: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560917575: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560921577: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560930854: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560933587: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560941583: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03560941621: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03560941672: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03560941725: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1120669836 - DLL 1120669858 = -000000022 (lead)
03560941760: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03560941792: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03560941841: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231338076131/1249231338076131.000000 (now: 1249231337876588, diff=199543) ...
03560941907: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560945582: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560953579: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560957578: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560965577: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560969579: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560977577: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560981578: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03560989578: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03560993581: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561001580: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561005581: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561013577: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561017580: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561025579: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561029577: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561037577: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561041578: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561049575: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561053577: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561061576: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561065578: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561073576: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561077577: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561085576: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561089577: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561097575: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561101574: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561109575: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561113573: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561121573: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561125573: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561133575: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561137575: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561141578: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03561141612: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03561141658: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03561141711: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1125584906 - DLL 1125584904 = 0000000002 (lag)
03561141746: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03561141778: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03561141828: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231338276131/1249231338276131.000000 (now: 1249231338076575, diff=199556) ...
03561145579: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561149577: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561157574: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561161577: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561169575: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561173578: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561181576: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561185576: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561193575: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561197577: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561205575: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561209577: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561217576: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561221578: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561229578: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561233580: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561241577: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561245578: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561253578: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561257590: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561265578: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561269580: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561277581: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561281582: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561289579: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561293580: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561301579: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561305581: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561313582: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561317591: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561325582: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561329583: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561337580: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561341585: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03561341618: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03561341674: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03561341717: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1130500477 - DLL 1130500462 = 0000000015 (lag)
03561341753: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03561341784: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03561341832: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231338476131/1249231338476131.000000 (now: 1249231338276580, diff=199551) ...
03561341894: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561349584: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561353582: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561361584: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561365582: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561373583: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561377583: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561385582: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561389583: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561397637: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561401588: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561409587: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561413585: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561421585: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561425587: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561433584: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561437585: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561445584: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561449586: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561457587: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561461586: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561469605: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC0, addr = 0x0000FFFFF0000400, length = 1
03561469648: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03561469705: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561473592: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03561474715: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561481591: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561485588: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561493588: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561497588: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561505587: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561509588: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561517586: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561521591: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561529589: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561533590: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561541593: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03561541627: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03561541685: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03561541730: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1135416212 - DLL 1135416202 = 0000000010 (lag)
03561541766: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03561541808: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03561541846: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231338676131/1249231338676131.000000 (now: 1249231338476593, diff=199538) ...
03561541919: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561545593: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561553588: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561557591: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561565599: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561569592: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561577619: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561581592: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561589590: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561593591: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561601590: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561605592: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561613590: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561617593: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561625591: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561629592: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561637591: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561641593: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561649591: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561653593: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561661592: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561665596: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561673595: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561677595: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561685593: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561689595: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561697593: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561701595: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561709594: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561713597: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561721594: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561725597: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561733595: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561737597: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561741599: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03561741635: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03561741691: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03561741734: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1140331737 - DLL 1140331734 = 0000000003 (lag)
03561741780: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03561741812: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03561741850: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231338876131/1249231338876131.000000 (now: 1249231338676597, diff=199534) ...
03561745600: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561749598: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561757597: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561761600: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561769596: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561773598: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561781596: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561785628: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561793597: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561797598: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561805600: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561809600: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561817598: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561821599: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561829598: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561833602: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561841599: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561845602: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561853599: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561857603: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561865600: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561869601: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561877600: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561881601: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561889600: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561893602: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561901600: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561905603: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561913601: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561917603: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561925602: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561929603: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561937602: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561941607: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03561941650: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03561941731: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03561941786: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1145248432 - DLL 1145248446 = -000000014 (lead)
03561941821: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03561941853: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03561941901: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231339076131/1249231339076131.000000 (now: 1249231338876648, diff=199483) ...
03561941968: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561949604: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561953605: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561961604: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561965604: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561973606: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561977605: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561985603: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03561989606: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03561997604: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562001609: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562009605: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562013606: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562021605: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562025606: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562033605: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562037607: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562045606: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562049608: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562057607: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562061617: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562069607: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562073609: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562081607: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562085609: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562093608: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562097610: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562105608: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562109609: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562117675: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562121611: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562129608: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562133610: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562141614: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03562141658: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03562141705: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03562141749: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1150162927 - DLL 1150162929 = -000000002 (lead)
03562141795: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03562141826: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03562141863: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231339276131/1249231339276131.000000 (now: 1249231339076610, diff=199521) ...
03562141973: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562145620: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562153609: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562157612: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562165610: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562169612: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562177611: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562181612: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562189611: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562193613: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562201611: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562205613: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562213612: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562217613: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562225612: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562229616: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562237613: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562241615: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562249613: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562253616: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562261615: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562265616: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562273614: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562277616: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562285614: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562289618: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562297615: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562301627: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562309635: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562313617: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562321616: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562325628: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562333627: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562337633: Debug (Watchdog.cpp)[ 119] Execute: (0x80536e8) watchdog 0x80536b0 hartbeat
03562337680: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562341630: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03562341663: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03562341707: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03562341760: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1155078629 - DLL 1155078607 = 0000000022 (lag)
03562341794: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03562341825: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
03562341863: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249231339476131/1249231339476131.000000 (now: 1249231339276610, diff=199521) ...
03562345633: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562349628: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562357627: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562361630: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562369628: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562373630: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562381629: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562385630: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562393628: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562397682: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562405629: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562409630: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562417628: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562421632: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562429629: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562433633: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562441631: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562445632: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562453630: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562457631: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562465630: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562469632: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562477630: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562481650: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC0, addr = 0x0000FFFFF0000400, length = 1
03562481693: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03562481735: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562489637: Error (configrom.cpp)[ 150] initialize: Could not parse config rom of node 0 on port 0
03562489680: Debug (devicemanager.cpp)[ 577] discover: Could not read config rom from device (node id 0). Skip device discovering for this node
03562489717: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03562489763: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03562489794: Debug (devicemanager.cpp)[ 560] discover: Probing node 1...
03562489824: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03562489858: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03562489937: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03562491103: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
03562491196: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03562491258: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562493644: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03562494272: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
03562494624: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03562494701: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562497642: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03562498266: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
03562498601: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03562501645: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03562502273: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
03562502619: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03562502760: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
03562505647: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03562506458: Debug (ieee1394service.cpp)[ 569] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
03562506581: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03562506702: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
03562513639: Error (configrom.cpp)[ 150] initialize: Could not parse config rom of node 1 on port 0
03562513682: Debug (devicemanager.cpp)[ 577] discover: Could not read config rom from device (node id 1). Skip device discovering for this node
03562513718: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03562513762: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03562513793: Debug (devicemanager.cpp)[ 560] discover: Probing node 2...
03562513823: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03562513854: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03562513897: Debug (devicemanager.cpp)[ 563] discover: Skipping local node (2)...
03562513927: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
03562513959: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
03562514001: Debug (devicemanager.cpp)[ 665] discover: Discovery finished...
03562514046: Debug (devicemanager.cpp)[1170] showDeviceInfo: ===== Device Manager =====
03562514091: Debug (Element.cpp)[ 121] show: Element DeviceManager
03562514139: Debug (devicemanager.cpp)[1178] showDeviceInfo: --- IEEE1394 Service  0 ---
03562514184: Debug (ieee1394service.cpp)[1528] show: Port:  0
03562514220: Debug (ieee1394service.cpp)[1529] show:  Name: ohci1394
03562514265: Debug (ieee1394service.cpp)[1531] show:  CycleTimerHelper: 0x8053520, IsoManager: 0x80534e0, WatchDog: 0x80536b0
03562514300: Debug (ieee1394service.cpp)[1536] show:  Time: 01159316289 (047s 1381cy 1857ticks)
Iso handler info:
Dumping IsoHandlerManager Stream handler information...
 State: 2
03562514434: Debug (PosixMutex.cpp)[ 180] Unlock: (DEVLST, 0x80525d8) unlock
03562514517: Debug (Configuration.cpp)[ 138] save: Not saving temporary config file: temporary
03562514558: Debug (Configuration.cpp)[ 135] save: Not saving readonly config file: /usr/local/share/libffado/configuration
03562514591: Debug (PosixMutex.cpp)[  94] Lock: (DEVBR, 0x8052618) lock
03562514632: Debug (PosixMutex.cpp)[  94] Lock: (DEVLST, 0x80525d8) lock
03562514663: Debug (PosixMutex.cpp)[ 180] Unlock: (DEVLST, 0x80525d8) unlock
03562514810: Debug (PosixMutex.cpp)[ 180] Unlock: (DEVBR, 0x8052618) unlock
03562514887: Debug (IsoHandlerManager.cpp)[1068] stopHandlers: enter...
03562514925: Debug (IsoHandlerManager.cpp)[ 936] pruneHandlers: enter...
03562514984: Debug (PosixThread.cpp)[ 190] Stop: (ISOXMT) Stop 0x80560c0 (thread: 0xb3bf6b90)
03562515032: Debug (PosixMutex.cpp)[  94] Lock: (ISOXMT, 0x80560e8) lock
03562515084: Debug (PosixThread.cpp)[  90] ThreadHandler: (ISOXMT) ThreadHandler: exit 0x80560c0
03562515172: Debug (PosixMutex.cpp)[ 180] Unlock: (ISOXMT, 0x80560e8) unlock
03562515214: Debug (PosixThread.cpp)[ 197] Stop: (ISOXMT) Stopped 0x80560c0 (thread: (nil))
03562515275: Debug (PosixThread.cpp)[ 190] Stop: (ISORCV) Stop 0x8056230 (thread: 0xb33f5b90)
03562515308: Debug (PosixMutex.cpp)[  94] Lock: (ISORCV, 0x8056258) lock
03562517643: Debug (PosixThread.cpp)[  90] ThreadHandler: (ISORCV) ThreadHandler: exit 0x8056230
03562517702: Debug (PosixMutex.cpp)[ 180] Unlock: (ISORCV, 0x8056258) unlock
03562517749: Debug (PosixThread.cpp)[ 197] Stop: (ISORCV) Stopped 0x8056230 (thread: (nil))
03562517800: Debug (PosixThread.cpp)[ 190] Stop: (CTRHLP) Stop 0x8055e70 (thread: 0xb43f7b90)
03562517836: Debug (PosixMutex.cpp)[  94] Lock: (CTRHLP, 0x8055e98) lock
03562541638: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
03562541677: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
03562541725: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
03562541776: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1159994450 - DLL 1159994457 = -000000007 (lead)
03562541812: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
03562541891: Debug (PosixThread.cpp)[  90] ThreadHandler: (CTRHLP) ThreadHandler: exit 0x8055e70
03562541953: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRHLP, 0x8055e98) unlock
03562542000: Debug (PosixThread.cpp)[ 197] Stop: (CTRHLP) Stopped 0x8055e70 (thread: (nil))
03562542042: Debug (ieee1394service.cpp)[1232] remBusResetHandler: Removing busreset handler (0x80563d8)
03562542078: Debug (ieee1394service.cpp)[1239] remBusResetHandler:  found
03562542175: Debug (PosixThread.cpp)[ 190] Stop: (BUSRST) Stop 0x8055ad8 (thread: 0xb5bfab90)
03562542219: Debug (PosixMutex.cpp)[  94] Lock: (BUSRST, 0x8055b00) lock
03562545641: Debug (PosixThread.cpp)[  90] ThreadHandler: (BUSRST) ThreadHandler: exit 0x8055ad8
03562545704: Debug (PosixMutex.cpp)[ 180] Unlock: (BUSRST, 0x8055b00) unlock
03562545751: Debug (PosixThread.cpp)[ 197] Stop: (BUSRST) Stopped 0x8055ad8 (thread: (nil))
03562545803: Debug (PosixThread.cpp)[ 190] Stop: (ARMSTD) Stop 0x8055b60 (thread: 0xb53f9b90)
03562545836: Debug (PosixMutex.cpp)[  94] Lock: (ARMSTD, 0x8055b88) lock
03562549636: Debug (PosixThread.cpp)[  90] ThreadHandler: (ARMSTD) ThreadHandler: exit 0x8055b60
03562549758: Debug (PosixMutex.cpp)[ 180] Unlock: (ARMSTD, 0x8055b88) unlock
03562549805: Debug (PosixThread.cpp)[ 197] Stop: (ARMSTD) Stopped 0x8055b60 (thread: (nil))
03562549872: Debug (PosixThread.cpp)[ 190] Stop: (ARMRT) Stop 0x8055be8 (thread: 0xb4bf8b90)
03562549910: Debug (PosixMutex.cpp)[  94] Lock: (ARMRT, 0x8055c10) lock
03562553639: Debug (PosixThread.cpp)[  90] ThreadHandler: (ARMRT) ThreadHandler: exit 0x8055be8
03562553716: Debug (PosixMutex.cpp)[ 180] Unlock: (ARMRT, 0x8055c10) unlock
03562553767: Debug (PosixThread.cpp)[ 197] Stop: (ARMRT) Stopped 0x8055be8 (thread: (nil))
03562553826: Debug (PosixThread.cpp)[ 174] Kill: (WDGCHK) Kill 0x80537a8 (thread: 0xb63fbb90)
03562554121: Debug (PosixMutex.cpp)[  94] Lock: (WDGCHK, 0x80537d0) lock
03562554207: Debug (PosixMutex.cpp)[ 180] Unlock: (WDGCHK, 0x80537d0) unlock
03562554255: Debug (PosixThread.cpp)[ 180] Kill: (WDGCHK) Killed 0x80537a8 (thread: 0xb63fbb90)
03562554293: Debug (PosixThread.cpp)[ 174] Kill: (WDGHBT) Kill 0x8053720 (thread: 0xb6bfcb90)
03562554417: Debug (PosixMutex.cpp)[  94] Lock: (WDGHBT, 0x8053748) lock
03562554480: Debug (PosixMutex.cpp)[ 180] Unlock: (WDGHBT, 0x8053748) unlock
03562554527: Debug (PosixThread.cpp)[ 180] Kill: (WDGHBT) Killed 0x8053720 (thread: 0xb6bfcb90)
03562554821: Debug (test-ffado.cpp)[ 190] exitfunction: Debug output flushed...
no message buffer overruns



(and the PCILynx dump while doing the ffado-test)
Plug ~ # nosy-dump
274610  dest=0xffc0, tl=0x11, read_quadlet_request, src=0xffc2, offs=0xfffff0000400, ack_pending
284654  dest=0xffc0, tl=0x12, read_quadlet_request, src=0xffc2, offs=0xfffff0000400, ack_pending
296686  dest=0xffc0, tl=0x13, read_quadlet_request, src=0xffc2, offs=0xfffff0000400, ack_pending
308754  dest=0xffc0, tl=0x14, read_quadlet_request, src=0xffc2, offs=0xfffff0000400, ack_pending
320784  dest=0xffc0, tl=0x15, read_quadlet_request, src=0xffc2, offs=0xfffff0000400, ack_pending
337158  dest=0xffc1, tl=0x3d, read_quadlet_request, src=0xffc2, offs=0xfffff0000400, no ack
340731  dest=0xffc1, tl=0x3e, read_quadlet_request, src=0xffc2, offs=0xfffff0000400, no ack
344807  dest=0xffc1, tl=0x3f, read_quadlet_request, src=0xffc2, offs=0xfffff0000400, no ack
348729  dest=0xffc1, tl=0x00, read_quadlet_request, src=0xffc2, offs=0xfffff0000400, no ack
352815  dest=0xffc1, tl=0x01, read_quadlet_request, src=0xffc2, offs=0xfffff0000400, no ack
361501  dest=0xffc0, tl=0x16, read_quadlet_request, src=0xffc2, offs=0xfffff0000400, ack_pending
372768  dest=0xffc0, tl=0x17, read_quadlet_request, src=0xffc2, offs=0xfffff0000400, ack_pending
384853  dest=0xffc0, tl=0x18, read_quadlet_request, src=0xffc2, offs=0xfffff0000400, ack_pending
396891  dest=0xffc0, tl=0x19, read_quadlet_request, src=0xffc2, offs=0xfffff0000400, ack_pending
408888  dest=0xffc0, tl=0x1a, read_quadlet_request, src=0xffc2, offs=0xfffff0000400, ack_pending
425236  dest=0xffc1, tl=0x02, read_quadlet_request, src=0xffc2, offs=0xfffff0000400, no ack
428502  dest=0xffc1, tl=0x03, read_quadlet_request, src=0xffc2, offs=0xfffff0000400, no ack
432506  dest=0xffc1, tl=0x04, read_quadlet_request, src=0xffc2, offs=0xfffff0000400, no ack
436522  dest=0xffc1, tl=0x05, read_quadlet_request, src=0xffc2, offs=0xfffff0000400, no ack
440521  dest=0xffc1, tl=0x06, read_quadlet_request, src=0xffc2, offs=0xfffff0000400, no ack

------=_Part_105409_294723580.1249233090825
Content-Type: text/plain; name=test04.txt
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename=test04.txt

Audio -- OHCI

Plug tests # ./ffado-test ListDevices
-----------------------------------------------
FFADO test and diagnostic utility
Part of the FFADO project -- www.ffado.org
Version: 2.999.0-1602M
(C) 2008, Daniel Wagner, Pieter Palmers
This program comes with ABSOLUTELY NO WARRANTY.
-----------------------------------------------

=== 1394 PORT 0 ===
  Node id  GUID                  VendorId     ModelId   Vendor - Model
   0       0x0030952650007643  0x00003095  0x00000000   Linux - ohci1394  -
   1       0x0008d340161520df  0x000008D3  0x00010001    -
no message buffer overruns



Plug tests # ./ffado-test Discover
-----------------------------------------------
FFADO test and diagnostic utility
Part of the FFADO project -- www.ffado.org
Version: 2.999.0-1602M
(C) 2008, Daniel Wagner, Pieter Palmers
This program comes with ABSOLUTELY NO WARRANTY.
-----------------------------------------------

00933945469: Debug (devicemanager.cpp)[ 358] discover: Starting discovery...
00934568610: Debug (Configuration.cpp)[ 163] showSetting:   Group: (null)
00934568909: Debug (Configuration.cpp)[ 185] showSetting:     vendorid = 2259 (0x000008D3)
00934569068: Debug (Configuration.cpp)[ 185] showSetting:     modelid = 65537 (0x00010001)
00934569229: Debug (Configuration.cpp)[ 209] showSetting:     vendorname = Hercules
00934569438: Debug (Configuration.cpp)[ 209] showSetting:     modelname = 16/12 FW
00934569635: Debug (Configuration.cpp)[ 185] showSetting:     driver = 0 (0x00000000)
00934570038: Debug (Configuration.cpp)[ 163] showSetting:   Group: (null)
00934570240: Debug (Configuration.cpp)[ 185] showSetting:     vendorid = 2259 (0x000008D3)
00934570374: Debug (Configuration.cpp)[ 185] showSetting:     modelid = 65537 (0x00010001)
00934570524: Debug (Configuration.cpp)[ 209] showSetting:     vendorname = Hercules
00934570715: Debug (Configuration.cpp)[ 209] showSetting:     modelname = 16/12 FW
00934570862: Debug (Configuration.cpp)[ 185] showSetting:     driver = 0 (0x00000000)
00934571277: Debug (Configuration.cpp)[ 163] showSetting:   Group: (null)
00934571478: Debug (Configuration.cpp)[ 185] showSetting:     vendorid = 2259 (0x000008D3)
00934571613: Debug (Configuration.cpp)[ 185] showSetting:     modelid = 65537 (0x00010001)
00934571765: Debug (Configuration.cpp)[ 209] showSetting:     vendorname = Hercules
00934571951: Debug (Configuration.cpp)[ 209] showSetting:     modelname = 16/12 FW
00934572098: Debug (Configuration.cpp)[ 185] showSetting:     driver = 0 (0x00000000)
00934572537: Debug (Configuration.cpp)[ 163] showSetting:   Group: (null)
00934572740: Debug (Configuration.cpp)[ 185] showSetting:     vendorid = 2259 (0x000008D3)
00934572879: Debug (Configuration.cpp)[ 185] showSetting:     modelid = 65537 (0x00010001)
00934573031: Debug (Configuration.cpp)[ 209] showSetting:     vendorname = Hercules
00934573217: Debug (Configuration.cpp)[ 209] showSetting:     modelname = 16/12 FW
00934573413: Debug (Configuration.cpp)[ 185] showSetting:     driver = 0 (0x00000000)
00934573793: Debug (Configuration.cpp)[ 163] showSetting:   Group: (null)
00934573996: Debug (Configuration.cpp)[ 185] showSetting:     vendorid = 2259 (0x000008D3)
00934574131: Debug (Configuration.cpp)[ 185] showSetting:     modelid = 65537 (0x00010001)
00934574283: Debug (Configuration.cpp)[ 209] showSetting:     vendorname = Hercules
00934574473: Debug (Configuration.cpp)[ 209] showSetting:     modelname = 16/12 FW
00934574619: Debug (Configuration.cpp)[ 185] showSetting:     driver = 0 (0x00000000)
00934588269: Error (ieee1394service.cpp)[ 750] doFcpTransaction: FCP transaction didn't succeed in 2 tries
00934588476: Warning (ieee1394service.cpp)[ 725] transactionBlock: FCP transaction failed
00934588639: Error (bebob_avdevice.cpp)[  96] probe: Number of channels command failed
00934596268: Error (ieee1394service.cpp)[ 750] doFcpTransaction: FCP transaction didn't succeed in 2 tries
00934596422: Warning (ieee1394service.cpp)[ 725] transactionBlock: FCP transaction failed
00934604290: Error (ieee1394service.cpp)[ 750] doFcpTransaction: FCP transaction didn't succeed in 2 tries
00934604436: Warning (ieee1394service.cpp)[ 725] transactionBlock: FCP transaction failed
00934604578: Error (avc_avdevice.cpp)[  88] probe: Subunit info command failed
00934604794: Debug (devicemanager.cpp)[ 665] discover: Discovery finished...
00934604999: Debug (devicemanager.cpp)[1170] showDeviceInfo: ===== Device Manager =====
00934605137: Debug (Element.cpp)[ 121] show: Element DeviceManager
00934605279: Debug (devicemanager.cpp)[1178] showDeviceInfo: --- IEEE1394 Service  0 ---
Iso handler info:
Dumping IsoHandlerManager Stream handler information...
 State: 2
no message buffer overruns


-----------------------------------------------
FFADO test and diagnostic utility
Part of the FFADO project -- www.ffado.org
Version: 2.999.0-1602M
(C) 2008, Daniel Wagner, Pieter Palmers
This program comes with ABSOLUTELY NO WARRANTY.
-----------------------------------------------

86020: Debug (Configuration.cpp)[  63] openFile: Could not open file: ~/.ffado/configuration
00825788307: Debug (devicemanager.cpp)[ 194] initialize: Found 1 firewire adapters (ports)
00825788481: Debug (IsoHandlerManager.cpp)[1131] setVerboseLevel: Setting verbose level to 8...
00825788518: Debug (ieee1394service.cpp)[1513] setVerboseLevel: Setting verbose level to 8...
00825788599: Debug (ieee1394service.cpp)[ 422] setThreadParameters: Switching IsoManager to (rt=0, prio=1)
00825788627: Debug (IsoHandlerManager.cpp)[ 528] setThreadParameters: (0x80534e0) switch to: (rt=0, prio=1)...
00825788724: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase
00825788794: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase
00825788810: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase' not found
00825788868: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase_xmit
00825788921: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase_xmit
00825788944: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase_xmit' not found
00825788997: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase_recv
00825789058: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase_recv
00825789074: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase_recv' not found
00825789094: Debug (ieee1394service.cpp)[ 428] setThreadParameters: Switching CycleTimerHelper to (rt=0, prio=1)
00825789115: Debug (CycleTimerHelper.cpp)[ 231] setThreadParameters: (0x8053520) switch to: (rt=0, prio=1)...
00825789207: Debug (Watchdog.cpp)[ 200] start: (0x80536b0) Starting watchdog...
00825789224: Debug (Watchdog.cpp)[ 201] start: Create hartbeat task/thread for 0x80536b0...
00825789260: Debug (Watchdog.cpp)[ 215] start:  hartbeat task: 0x80536e8, thread 0x8053720...
00825789275: Debug (Watchdog.cpp)[ 217] start: Create check task/thread for 0x80536b0...
00825789326: Debug (Watchdog.cpp)[ 231] start:  check task: 0x8053770, thread 0x80537a8...
00825789349: Debug (PosixMutex.cpp)[  94] Lock: (WDGHBT, 0x8053748) lock
00825789446: Debug (PosixMutex.cpp)[  94] Lock: (WDGHBT, 0x8053748) lock
00825789469: Debug (PosixMutex.cpp)[ 180] Unlock: (WDGHBT, 0x8053748) unlock
00825789492: Debug (PosixMutex.cpp)[  94] Lock: (WDGCHK, 0x80537d0) lock
00825789559: Debug (PosixMutex.cpp)[  94] Lock: (WDGCHK, 0x80537d0) lock
00825789605: Debug (PosixMutex.cpp)[ 180] Unlock: (WDGHBT, 0x8053748) unlock
00825789649: Debug (PosixMutex.cpp)[ 180] Unlock: (WDGCHK, 0x80537d0) unlock
00825789672: Debug (Watchdog.cpp)[ 249] start: (0x80536b0) Watchdog running...
00825789894: Debug (PosixMutex.cpp)[  94] Lock: (BUSRST, 0x8055b00) lock
00825789982: Debug (PosixMutex.cpp)[  94] Lock: (BUSRST, 0x8055b00) lock
00825790005: Debug (PosixMutex.cpp)[ 180] Unlock: (WDGCHK, 0x80537d0) unlock
00825790037: Debug (PosixMutex.cpp)[ 180] Unlock: (BUSRST, 0x8055b00) unlock
00825790053: Debug (PosixMutex.cpp)[  94] Lock: (ARMSTD, 0x8055b88) lock
00825790118: Debug (PosixMutex.cpp)[  94] Lock: (ARMSTD, 0x8055b88) lock
00825790140: Debug (PosixMutex.cpp)[ 180] Unlock: (BUSRST, 0x8055b00) unlock
00825790176: Debug (PosixMutex.cpp)[ 180] Unlock: (ARMSTD, 0x8055b88) unlock
00825790193: Debug (PosixMutex.cpp)[  94] Lock: (ARMRT, 0x8055c10) lock
00825790255: Debug (PosixMutex.cpp)[  94] Lock: (ARMRT, 0x8055c10) lock
00825790279: Debug (PosixMutex.cpp)[ 180] Unlock: (ARMSTD, 0x8055b88) unlock
00825790309: Debug (PosixMutex.cpp)[ 180] Unlock: (ARMRT, 0x8055c10) unlock
00825790415: Debug (ieee1394service.cpp)[ 331] initialize: This system supports the raw1394_read_cycle_timer call, using it.
00825790583: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.min_split_timeout_usecs
00825790646: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.min_split_timeout_usecs
00825790673: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.min_split_timeout_usecs' not found
00825790695: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00825790724: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00825790739: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00825790758: Debug (ieee1394service.cpp)[ 965] getSplitTimeoutUsecs: reading SPLIT_TIMEOUT on node 0x0...
00825791002: Debug (PosixMutex.cpp)[ 180] Unlock: (ARMRT, 0x8055c10) unlock
00825792047: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC0, addr = 0x0000FFFFF0000018, length = 1
    0: 01000000 
00825792135: Debug (ieee1394service.cpp)[ 972] getSplitTimeoutUsecs:  READ HI: 0x01000000
00825793705: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC0, addr = 0x0000FFFFF000001C, length = 1
    0: 00000000 
00825793855: Debug (ieee1394service.cpp)[ 979] getSplitTimeoutUsecs:  READ LO: 0x00000000
00825793901: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00825793938: Debug (ieee1394service.cpp)[ 372] initialize: Minimum SPLIT_TIMEOUT: 1000000. Current: 1000000
00825793984: Debug (CycleTimerHelper.cpp)[ 116] Start: Start 0x8053520...
00825794027: Debug (CycleTimerHelper.cpp)[ 149] initValues: (0x8053520) Init values...
00825794070: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
00825794102: Debug (CycleTimerHelper.cpp)[ 156] initValues: Read CTR...
00825794150: Debug (CycleTimerHelper.cpp)[ 167] initValues:  read : CTR:  1658794692, local:  1249228602728898
00825794187: Debug (CycleTimerHelper.cpp)[ 173] initValues:   ctr   : 0x62DF32C4  1215194820 (049s 3571cy 0708ticks)
00825794228: Debug (CycleTimerHelper.cpp)[ 179] initValues: requesting DLL re-init...
00825797344: Debug (CycleTimerHelper.cpp)[ 308] initDLL:  (0x8053520) First run
00825797401: Debug (CycleTimerHelper.cpp)[ 310] initDLL:   DLL bandwidth: 0.500000 Hz (rel: 0.100000)
00825797476: Debug (CycleTimerHelper.cpp)[ 313] initDLL:   usecs/update: 200000, ticks/update: 4915200, m_dll_e2: 4915200.000000
00825797527: Debug (CycleTimerHelper.cpp)[ 316] initDLL:   usecs current: 1249228602732076.000000, next: 1249228602932076.000000
00825797577: Debug (CycleTimerHelper.cpp)[ 319] initDLL:   ticks current: 1215272923.000000, next: 1220188123.000000
00825797626: Debug (CycleTimerHelper.cpp)[ 188] initValues: ready...
00825797658: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
00825797725: Debug (Watchdog.cpp)[ 281] registerThread: (0x80536b0) Adding thread 0x8055e70
00825797826: Debug (PosixMutex.cpp)[  94] Lock: (CTRHLP, 0x8055e98) lock
00825797949: Debug (PosixMutex.cpp)[  94] Lock: (CTRHLP, 0x8055e98) lock
00825798001: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRHLP, 0x8055e98) unlock
00825798052: Debug (IsoHandlerManager.cpp)[1131] setVerboseLevel: Setting verbose level to 8...
00825798128: Debug (IsoHandlerManager.cpp)[ 569] init: Initializing ISO manager 0x80534e0...
00825798251: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase
00825798345: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase
00825798395: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase' not found
00825798475: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase_xmit
00825798572: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase_xmit
00825798663: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase_xmit' not found
00825798761: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase_recv
00825798842: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase_recv
00825798893: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase_recv' not found
00825798979: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.isotask_activity_timeout_usecs
00825799080: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.isotask_activity_timeout_usecs
00825799122: Debug (Configuration.cpp)[ 268] getValueForSetting: path 'ieee1394.isomanager.isotask_activity_timeout_usecs' not found
00825799165: Debug (IsoHandlerManager.cpp)[ 590] init: Create iso thread for 0x80534e0 transmit...
00825799207: Debug (IsoHandlerManager.cpp)[ 445] setVerboseLevel: Setting verbose level to 8...
00825799259: Debug (Thread.h)[ 124] setVerboseLevel: (ISOXMT) Setting verbose level to 8...
00825799293: Debug (IsoHandlerManager.cpp)[ 609] init: Create iso thread for 0x80534e0 receive...
00825799335: Debug (IsoHandlerManager.cpp)[ 445] setVerboseLevel: Setting verbose level to 8...
00825799378: Debug (Thread.h)[ 124] setVerboseLevel: (ISORCV) Setting verbose level to 8...
00825799419: Debug (Watchdog.cpp)[ 281] registerThread: (0x80536b0) Adding thread 0x80560c0
00825799475: Debug (Watchdog.cpp)[ 281] registerThread: (0x80536b0) Adding thread 0x8056230
00825799527: Debug (PosixThread.cpp)[ 157] Start: (ISOXMT) Create non RT thread 0x80560c0
00825799563: Debug (PosixMutex.cpp)[  94] Lock: (ISOXMT, 0x80560e8) lock
00825799678: Debug (PosixMutex.cpp)[  94] Lock: (ISOXMT, 0x80560e8) lock
00825799726: Debug (PosixMutex.cpp)[ 180] Unlock: (ISOXMT, 0x80560e8) unlock
00825799770: Debug (PosixThread.cpp)[ 157] Start: (ISORCV) Create non RT thread 0x8056230
00825799831: Debug (PosixMutex.cpp)[  94] Lock: (ISORCV, 0x8056258) lock
00825799917: Debug (PosixMutex.cpp)[  94] Lock: (ISORCV, 0x8056258) lock
00825799962: Debug (PosixMutex.cpp)[ 180] Unlock: (ISORCV, 0x8056258) unlock
00825800009: Debug (ieee1394service.cpp)[ 422] setThreadParameters: Switching IsoManager to (rt=0, prio=1)
00825800063: Debug (IsoHandlerManager.cpp)[ 528] setThreadParameters: (0x80534e0) switch to: (rt=0, prio=1)...
00825800175: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase
00825800281: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase
00825800333: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase' not found
00825800412: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase_xmit
00825800506: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase_xmit
00825800547: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase_xmit' not found
00825800634: Debug (Configuration.cpp)[ 307] getSetting:   temporary has no setting ieee1394.isomanager.prio_increase_recv
00825800716: Debug (Configuration.cpp)[ 307] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.isomanager.prio_increase_recv
00825800765: Debug (Configuration.cpp)[ 247] getValueForSetting: path 'ieee1394.isomanager.prio_increase_recv' not found
00825800800: Debug (PosixThread.cpp)[ 245] DropRealTime: (ISOXMT, 0x80560c0) Drop realtime
00825800877: Debug (PosixThread.cpp)[ 245] DropRealTime: (ISORCV, 0x8056230) Drop realtime
00825800919: Debug (ieee1394service.cpp)[ 428] setThreadParameters: Switching CycleTimerHelper to (rt=0, prio=1)
00825800961: Debug (CycleTimerHelper.cpp)[ 231] setThreadParameters: (0x8053520) switch to: (rt=0, prio=1)...
00825801029: Debug (PosixThread.cpp)[ 245] DropRealTime: (CTRHLP, 0x8055e70) Drop realtime
00825801079: Debug (ieee1394service.cpp)[1612] setThreadParameters: (0x8055bc8) switch to: (rt=0, prio=1)...
00825801113: Debug (PosixThread.cpp)[ 245] DropRealTime: (ARMRT, 0x8055be8) Drop realtime
00825801235: Debug (ieee1394service.cpp)[1224] addBusResetHandler: Adding busreset handler (0x80563d8)
00825799813: Debug (PosixThread.cpp)[  78] ThreadHandler: (ISOXMT) ThreadHandler: start 0x80560c0
00825801357: Debug (PosixMutex.cpp)[ 180] Unlock: (ISOXMT, 0x80560e8) unlock
00825801394: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00825798087: Debug (CycleTimerHelper.cpp)[ 195] Init: Initialize 0x8053520...
00825801507: Debug (ieee1394service.cpp)[1224] addBusResetHandler: Adding busreset handler (0x80563f8)
00825801558: Debug (PosixThread.cpp)[  78] ThreadHandler: (CTRHLP) ThreadHandler: start 0x8055e70
00825801591: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRHLP, 0x8055e98) unlock
00825801632: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
00825801674: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
00825801733: Debug (CycleTimerHelper.cpp)[ 393] Execute: (0x8053520) have to retry CTR read, diff unrealistic: diff: 1215380989, max: +/- 3072 (try: 10) 0
00825801789: Debug (Element.cpp)[ 129] setVerboseLevel: Setting verbose level to 8...
00825801840: Debug (StreamProcessorManager.cpp)[1491] setVerboseLevel: Setting verbose level to 8...
00825801885: Debug (Thread.h)[ 124] setVerboseLevel: (ISOXMT) Setting verbose level to 8...
00825801927: Debug (IsoHandlerManager.cpp)[ 445] setVerboseLevel: Setting verbose level to 8...
00825801957: Debug (Thread.h)[ 124] setVerboseLevel: (ISORCV) Setting verbose level to 8...
00825801995: Debug (IsoHandlerManager.cpp)[ 445] setVerboseLevel: Setting verbose level to 8...
00825802025: Debug (IsoHandlerManager.cpp)[1131] setVerboseLevel: Setting verbose level to 8...
00825802064: Debug (ieee1394service.cpp)[1513] setVerboseLevel: Setting verbose level to 8...
00825802101: Debug (devicemanager.cpp)[1165] setVerboseLevel: Setting verbose level to 8...
00825802147: Debug (devicemanager.cpp)[ 358] discover: Starting discovery...
00825802223: Debug (Element.cpp)[ 129] setVerboseLevel: Setting verbose level to 8...
00825802272: Debug (StreamProcessorManager.cpp)[1491] setVerboseLevel: Setting verbose level to 8...
00825802308: Debug (Thread.h)[ 124] setVerboseLevel: (ISOXMT) Setting verbose level to 8...
00825802348: Debug (IsoHandlerManager.cpp)[ 445] setVerboseLevel: Setting verbose level to 8...
00825802378: Debug (Thread.h)[ 124] setVerboseLevel: (ISORCV) Setting verbose level to 8...
00825802417: Debug (IsoHandlerManager.cpp)[ 445] setVerboseLevel: Setting verbose level to 8...
00825802447: Debug (IsoHandlerManager.cpp)[1131] setVerboseLevel: Setting verbose level to 8...
00825802494: Debug (ieee1394service.cpp)[1513] setVerboseLevel: Setting verbose level to 8...
00825802528: Debug (devicemanager.cpp)[1165] setVerboseLevel: Setting verbose level to 8...
00825802590: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00825802636: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00825802678: Debug (devicemanager.cpp)[ 385] discover: Probing node 0...
00825802709: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00825802748: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00825802782: Debug (devicemanager.cpp)[ 388] discover: Skipping local node (0)...
00825802823: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00825802858: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00825802897: Debug (devicemanager.cpp)[ 385] discover: Probing node 1...
00825802928: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00825802971: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00825803074: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00825805328: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
00825805409: Debug (CycleTimerHelper.cpp)[ 308] initDLL:  (0x8053520) First run
00825805457: Debug (CycleTimerHelper.cpp)[ 310] initDLL:   DLL bandwidth: 0.500000 Hz (rel: 0.100000)
00825805518: Debug (CycleTimerHelper.cpp)[ 313] initDLL:   usecs/update: 200000, ticks/update: 4915200, m_dll_e2: 4915200.000000
00825805570: Debug (CycleTimerHelper.cpp)[ 316] initDLL:   usecs current: 1249228602740154.000000, next: 1249228602940154.000000
00825805616: Debug (CycleTimerHelper.cpp)[ 319] initDLL:   ticks current: 1215471452.000000, next: 1220386652.000000
00825805681: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1215478184 - DLL 1215478185 = -000000001 (lead)
00825805720: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
00825805775: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
00825805817: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228602940154/1249228602940154.000000 (now: 1249228602740566, diff=199588) ...
00825800046: Debug (PosixThread.cpp)[  78] ThreadHandler: (ISORCV) ThreadHandler: start 0x8056230
00825805921: Debug (PosixMutex.cpp)[ 180] Unlock: (ISORCV, 0x8056258) unlock
00825805966: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00825809884: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
    0: 97370404 
00825810036: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00825813318: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00825813369: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00825817319: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00825820900: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000404, length = 1
    0: 34393331 
00825821047: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00825825312: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00825825362: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00825829322: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00825831709: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000408, length = 1
    0: 12506460 
00825831860: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00825833317: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00825837323: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00825840784: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF000040C, length = 1
    0: 40D30800 
00825840934: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00825841318: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00825845313: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00825849322: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00825853665: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00825853738: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000410, length = 1
    0: DF201516 
00825853865: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00825857329: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00825861325: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00825863531: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000414, length = 1
    0: EF660400 
00825863679: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00825865320: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00825865382: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00825872833: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000418, length = 1
    0: C083000C 
00825872981: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00825873322: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00825877313: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00825877371: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00825883417: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF000041C, length = 1
    0: D3080003 
00825883566: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00825885321: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00825885371: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00825889324: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00825894813: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000420, length = 1
    0: 07000081 
00825894962: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00825897322: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00825897371: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00825901320: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00825904021: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000424, length = 1
    0: 010000D1 
00825904166: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00825905360: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00825909323: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00825913202: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF000043C, length = 1
    0: 3E310700 
00825913394: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00825913320: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00825917358: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00825921324: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00825923961: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000440, length = 1
    0: 00000080 
00825924114: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00825925322: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00825929323: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00825933312: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00825935325: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000444, length = 1
    0: 09040000 
00825935468: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00825937320: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00825941324: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00825944392: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000448, length = 1
    0: 00650048 
00825944539: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00825945320: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00825949317: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00825953324: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00825955588: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF000044C, length = 1
    0: 00630072 
00825956057: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00825957323: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00825957377: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00825965319: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00825966460: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000450, length = 1
    0: 006C0075 
00825966927: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00825969322: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00825969421: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00825977319: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00825978914: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000454, length = 1
    0: 00730065 
00825979390: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00825981325: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00825981378: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00825988089: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000458, length = 1
    0: 00000000 
00825988560: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00825989323: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00825993317: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00825993390: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00825998772: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000428, length = 1
    0: A20B0400 
00825999252: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826001323: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826001388: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826005326: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826009316: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
00826009358: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
00826009418: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
00826009482: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1220486813 - DLL 1220486823 = -000000010 (lead)
00826009536: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
00826009569: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
00826009614: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228603140154/1249228603140154.000000 (now: 1249228602944363, diff=195791) ...
00826010216: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF000042C, length = 1
    0: D3080012 
00826010698: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826013327: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826013378: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826017329: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826019260: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000430, length = 1
    0: 00001013 
00826019736: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826021324: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826025379: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826028595: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000434, length = 1
    0: 01000117 
00826029075: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826029325: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826033327: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826037327: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826039123: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000438, length = 1
    0: 09000081 
00826039585: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826041325: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826041427: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826049322: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826050546: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF000045C, length = 1
    0: 47E40600 
00826051008: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826053327: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826053393: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826059755: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000460, length = 1
    0: 00000080 
00826060250: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826061327: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826061380: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826065330: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826070346: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000464, length = 1
    0: 09040000 
00826070815: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826073328: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826073380: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826077330: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826079396: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000468, length = 1
    0: 00360031 
00826079862: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826081326: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826085330: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826089318: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826092231: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF000046C, length = 1
    0: 00320031 
00826092699: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826097320: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826097371: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826101328: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826102754: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000470, length = 1
    0: 00460020 
00826103262: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826105327: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826109331: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826112100: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000474, length = 1
    0: 00000057 
00826112568: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826113325: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826117403: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826117454: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826117511: Debug (PosixMutex.cpp)[  94] Lock: (DEVLST, 0x80525d8) lock
00826117651: Debug (DeviceStringParser.cpp)[ 376] show: DeviceStringParser: 0x8052778
00826117767: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826117812: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826117854: Debug (devicemanager.cpp)[ 560] discover: Probing node 0...
00826117886: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826117924: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826117955: Debug (devicemanager.cpp)[ 563] discover: Skipping local node (0)...
00826117993: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826118025: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826118067: Debug (devicemanager.cpp)[ 560] discover: Probing node 1...
00826118098: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826118135: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826118201: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826121337: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826123839: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000400, length = 1
    0: 97370404 
00826124363: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826125329: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826129321: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826133331: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826134865: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000404, length = 1
    0: 34393331 
00826135329: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826137329: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826137381: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826144045: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000408, length = 1
    0: 12506460 
00826144561: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826145328: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826149321: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826149373: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826154725: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF000040C, length = 1
    0: 40D30800 
00826155198: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826157329: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826157390: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826161331: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826166124: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000410, length = 1
    0: DF201516 
00826166252: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826169334: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826169419: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826173333: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826175176: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000414, length = 1
    0: EF660400 
00826175308: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826177332: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826181333: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826184502: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000418, length = 1
    0: C083000C 
00826184629: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826185333: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826189323: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826193333: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826195032: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF000041C, length = 1
    0: D3080003 
00826195172: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826197335: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826197407: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826205326: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826206465: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000420, length = 1
    0: 07000081 
00826206600: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826209337: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826209406: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
00826209451: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
00826209503: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
00826209558: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1225403866 - DLL 1225403862 = 0000000004 (lag)
00826209629: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
00826209674: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
00826209715: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228603340154/1249228603340154.000000 (now: 1249228603144464, diff=195690) ...
00826209796: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826215672: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000424, length = 1
    0: 010000D1 
00826215821: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826217336: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826217425: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826221335: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826226280: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF000043C, length = 1
    0: 3E310700 
00826226417: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826229335: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826229403: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826233335: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826235343: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000440, length = 1
    0: 00000080 
00826235480: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826237335: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826241334: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826245323: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826246756: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000444, length = 1
    0: 09040000 
00826246889: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826249333: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826253335: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826255804: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000448, length = 1
    0: 00650048 
00826255937: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826257336: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826257416: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826265329: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826266409: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF000044C, length = 1
    0: 00630072 
00826266553: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826269337: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826269418: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826275627: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000450, length = 1
    0: 006C0075 
00826275775: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826277338: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826277414: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826281346: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826287035: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000454, length = 1
    0: 00730065 
00826287170: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826289336: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826289404: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826293336: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826296092: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000458, length = 1
    0: 00000000 
00826296225: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826297344: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826301336: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826305324: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826306714: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000428, length = 1
    0: A20B0400 
00826306845: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826309337: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826313337: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826315760: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF000042C, length = 1
    0: D3080012 
00826315891: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826317340: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826317426: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826325329: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826328607: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000430, length = 1
    0: 00001013 
00826328738: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826329337: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826333327: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826337337: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826339428: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000434, length = 1
    0: 01000117 
00826339561: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826341339: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826341429: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826348474: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000438, length = 1
    0: 09000081 
00826348632: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826349338: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826353326: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826353407: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826359549: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF000045C, length = 1
    0: 47E40600 
00826359697: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826361340: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826361409: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826365338: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826371843: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000460, length = 1
    0: 00000080 
00826371975: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826373339: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826373408: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826377338: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826382463: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000464, length = 1
    0: 09040000 
00826382595: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826385338: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826385405: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826389338: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826391669: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000468, length = 1
    0: 00360031 
00826391804: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826393339: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826397387: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826401328: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826404360: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF000046C, length = 1
    0: 00320031 
00826404491: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826409334: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826409403: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
00826409451: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
00826409503: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
00826409559: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1230319073 - DLL 1230319076 = -000000003 (lead)
00826409600: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
00826409640: Debug (CycleTimerHelper.cpp)[ 326] Execute: Execute 0x8053520...
00826409680: Debug (CycleTimerHelper.cpp)[ 354] Execute: (0x8053520) Sleep until 1249228603540154/1249228603540154.000000 (now: 1249228603344429, diff=195725) ...
00826409757: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826413342: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826415038: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000470, length = 1
    0: 00460020 
00826415173: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826417340: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826421339: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826424212: Debug (ieee1394service.cpp)[ 560] readNoLock: read: node 0xFFC1, addr = 0x0000FFFFF0000474, length = 1
    0: 00000057 
00826424345: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826425339: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826429355: Debug (configrom.cpp)[ 562] printConfigRomDebug: Config ROM
00826429415: Debug (configrom.cpp)[ 563] printConfigRomDebug: 	Current Node Id:	1
00826429453: Debug (configrom.cpp)[ 564] printConfigRomDebug: 	GUID:			0x0008D340161520DF
00826429498: Debug (configrom.cpp)[ 565] printConfigRomDebug: 	Vendor Name:		
00826429533: Debug (configrom.cpp)[ 566] printConfigRomDebug: 	Model Name:		
00826429577: Debug (configrom.cpp)[ 567] printConfigRomDebug: 	Node Vendor ID:		0x0008d3
00826429614: Debug (configrom.cpp)[ 568] printConfigRomDebug: 	Model Id:		0x00010001
00826429659: Debug (configrom.cpp)[ 569] printConfigRomDebug: 	Unit Specifier ID:	0x0008d3
00826429693: Debug (configrom.cpp)[ 570] printConfigRomDebug: 	Unit version:		0x00100000
00826429736: Debug (configrom.cpp)[ 571] printConfigRomDebug: 	ISO resource manager:	0
00826429770: Debug (configrom.cpp)[ 572] printConfigRomDebug: 	Cycle master capable:	1
00826429811: Debug (configrom.cpp)[ 573] printConfigRomDebug: 	Bus manager capable:	0
00826429845: Debug (configrom.cpp)[ 574] printConfigRomDebug: 	Cycle clock accuracy:	100
00826429890: Debug (configrom.cpp)[ 576] printConfigRomDebug: 	Max rec:		5 (max asy payload: 64 bytes)
00826429939: Debug (devicemanager.cpp)[1014] getDriverForDevice: Probing for supported device...
00826429988: Debug (devicemanager.cpp)[ 937] getDriverForDeviceDo: Trying BeBoB...
00826430102: Debug (Configuration.cpp)[ 394] getDeviceSetting:   temporary has no device definitions
00826430324: Debug (Configuration.cpp)[ 385] getDeviceSetting:   device VME for 8D3:10001 found in /usr/local/share/libffado/configuration
00826430379: Debug (Configuration.cpp)[ 163] showSetting:   Group: (null)
00826430472: Debug (Configuration.cpp)[ 185] showSetting:     vendorid = 2259 (0x000008D3)
00826430516: Debug (Configuration.cpp)[ 185] showSetting:     modelid = 65537 (0x00010001)
00826430571: Debug (Configuration.cpp)[ 209] showSetting:     vendorname = Hercules
00826430613: Debug (Configuration.cpp)[ 209] showSetting:     modelname = 16/12 FW
00826430657: Debug (Configuration.cpp)[ 185] showSetting:     driver = 0 (0x00000000)
00826430781: Debug (devicemanager.cpp)[ 944] getDriverForDeviceDo: Trying ECHO Audio FireWorks...
00826430907: Debug (Configuration.cpp)[ 394] getDeviceSetting:   temporary has no device definitions
00826431049: Debug (Configuration.cpp)[ 385] getDeviceSetting:   device VME for 8D3:10001 found in /usr/local/share/libffado/configuration
00826431099: Debug (Configuration.cpp)[ 163] showSetting:   Group: (null)
00826431138: Debug (Configuration.cpp)[ 185] showSetting:     vendorid = 2259 (0x000008D3)
00826431198: Debug (Configuration.cpp)[ 185] showSetting:     modelid = 65537 (0x00010001)
00826431237: Debug (Configuration.cpp)[ 209] showSetting:     vendorname = Hercules
00826431280: Debug (Configuration.cpp)[ 209] showSetting:     modelname = 16/12 FW
00826431316: Debug (Configuration.cpp)[ 185] showSetting:     driver = 0 (0x00000000)
00826431376: Debug (devicemanager.cpp)[ 951] getDriverForDeviceDo: Trying Oxford FW90x...
00826431473: Debug (Configuration.cpp)[ 394] getDeviceSetting:   temporary has no device definitions
00826431618: Debug (Configuration.cpp)[ 385] getDeviceSetting:   device VME for 8D3:10001 found in /usr/local/share/libffado/configuration
00826431657: Debug (Configuration.cpp)[ 163] showSetting:   Group: (null)
00826431704: Debug (Configuration.cpp)[ 185] showSetting:     vendorid = 2259 (0x000008D3)
00826431741: Debug (Configuration.cpp)[ 185] showSetting:     modelid = 65537 (0x00010001)
00826431787: Debug (Configuration.cpp)[ 209] showSetting:     vendorname = Hercules
00826431824: Debug (Configuration.cpp)[ 209] showSetting:     modelname = 16/12 FW
00826431867: Debug (Configuration.cpp)[ 185] showSetting:     driver = 0 (0x00000000)
00826431918: Debug (devicemanager.cpp)[ 966] getDriverForDeviceDo: Trying Generic AV/C...
00826432022: Debug (Configuration.cpp)[ 394] getDeviceSetting:   temporary has no device definitions
00826432153: Debug (Configuration.cpp)[ 385] getDeviceSetting:   device VME for 8D3:10001 found in /usr/local/share/libffado/configuration
00826432215: Debug (Configuration.cpp)[ 163] showSetting:   Group: (null)
00826432254: Debug (Configuration.cpp)[ 185] showSetting:     vendorid = 2259 (0x000008D3)
00826432298: Debug (Configuration.cpp)[ 185] showSetting:     modelid = 65537 (0x00010001)
00826432336: Debug (Configuration.cpp)[ 209] showSetting:     vendorname = Hercules
00826432379: Debug (Configuration.cpp)[ 209] showSetting:     modelname = 16/12 FW
00826432414: Debug (Configuration.cpp)[ 185] showSetting:     driver = 0 (0x00000000)
00826432469: Debug (devicemanager.cpp)[ 973] getDriverForDeviceDo: Trying Motu...
00826432514: Debug (devicemanager.cpp)[ 980] getDriverForDeviceDo: Trying Dice...
00826432613: Debug (Configuration.cpp)[ 394] getDeviceSetting:   temporary has no device definitions
00826432744: Debug (Configuration.cpp)[ 385] getDeviceSetting:   device VME for 8D3:10001 found in /usr/local/share/libffado/configuration
00826432797: Debug (Configuration.cpp)[ 163] showSetting:   Group: (null)
00826432832: Debug (Configuration.cpp)[ 185] showSetting:     vendorid = 2259 (0x000008D3)
00826432879: Debug (Configuration.cpp)[ 185] showSetting:     modelid = 65537 (0x00010001)
00826432920: Debug (Configuration.cpp)[ 209] showSetting:     vendorname = Hercules
00826432965: Debug (Configuration.cpp)[ 209] showSetting:     modelname = 16/12 FW
00826433002: Debug (Configuration.cpp)[ 185] showSetting:     driver = 0 (0x00000000)
00826433062: Debug (devicemanager.cpp)[1022] getDriverForDevice:  no supported device found, trying generic support...
00826433099: Debug (devicemanager.cpp)[ 937] getDriverForDeviceDo: Trying BeBoB...
ExtendedPlugInfoCmd:
  Request:
    0:	01 ff 02 c0  00 00 00 01  ff 02 00 
    0:	0x01	AVCCommand ctype ('status')
    1:	0xff	AVCCommand subunit (subunit_type = 31, subunit_id = 7)
    2:	0x02	AVCCommand opcode
    3:	0xc0	ExtendedPlugInfoCmd subFunction
    4:	0x00	PlugAddress plugDirection
    5:	0x00	PlugAddress addressMode
    6:	0x00	UnitPlugAddress plugType
    7:	0x01	UnitPlugAddress plugId
    8:	0xff	UnitPlugAddress reserved
    9:	0x02	ExtendedPlugInfoInfoType infoType (NoOfChannels)
   10:	0x00	ExtendedPlugInfoPlugNumberOfChannelsSpecificData: number of channels

00826433686: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826433755: Debug (ieee1394service.cpp)[ 804] doFcpTransactionTry: fcp request: node 0xFFC1, length = 12 bytes
    0: C002FF01 01000000 000002FF 
00826433941: Debug (ieee1394service.cpp)[ 615] writeNoLock: write: node 0xFFC1, addr = 0x0000FFFFF0000B00, length = 3
    0: C002FF01 01000000 000002FF 
00826437346: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826433394: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826442016: Debug (ieee1394service.cpp)[ 811] doFcpTransactionTry: write of FCP request failed
00826442065: Debug (ieee1394service.cpp)[ 746] doFcpTransaction: FCP transaction try 0 failed
00826445366: Debug (ieee1394service.cpp)[ 795] doFcpTransactionTry: could not start FCP listen (err=-1, errno=114)
00826445441: Debug (ieee1394service.cpp)[ 746] doFcpTransaction: FCP transaction try 1 failed
00826449333: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826449390: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826449432: Error (ieee1394service.cpp)[ 750] doFcpTransaction: FCP transaction didn't succeed in 2 tries
00826449472: Warning (ieee1394service.cpp)[ 725] transactionBlock: FCP transaction failed
00826449505: Debug (avc_generic.cpp)[ 265] fire: no response
00826449552: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826449598: Error (bebob_avdevice.cpp)[  96] probe: Number of channels command failed
00826449660: Debug (devicemanager.cpp)[ 944] getDriverForDeviceDo: Trying ECHO Audio FireWorks...
EfcOverAVCCmd:
  Request:
    0:	00 ff 00 00  00 00 00 00  00 00 00 06  00 00 00 00 
   16:	00 00 00 01  00 00 00 00  00 00 00 00  00 00 00 00 
    0:	0x00	AVCCommand ctype ('control')
    1:	0xff	AVCCommand subunit (subunit_type = 31, subunit_id = 7)
    2:	0x00	AVCCommand opcode
    3:	0x00	VendorDependentCmd companyid[2]
    4:	0x00	VendorDependentCmd companyid[1]
    5:	0x00	VendorDependentCmd companyid[0]
    6:	0x00	Dummy byte 1
    7:	0x00	Dummy byte 1
    8:	0x06000000	EFC length
   12:	0x00000000	EFC header version
   16:	0x02000000	EFC header seqnum
   20:	0x00000000	EFC header category
   24:	0x00000000	EFC header command
   28:	0x00000000	EFC header return value

00826450027: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826450078: Debug (ieee1394service.cpp)[ 795] doFcpTransactionTry: could not start FCP listen (err=-1, errno=114)
00826450122: Debug (ieee1394service.cpp)[ 746] doFcpTransaction: FCP transaction try 0 failed
00826453338: Debug (ieee1394service.cpp)[ 795] doFcpTransactionTry: could not start FCP listen (err=-1, errno=114)
00826453383: Debug (ieee1394service.cpp)[ 746] doFcpTransaction: FCP transaction try 1 failed
00826457325: Error (ieee1394service.cpp)[ 750] doFcpTransaction: FCP transaction didn't succeed in 2 tries
00826457376: Warning (ieee1394service.cpp)[ 725] transactionBlock: FCP transaction failed
00826457407: Debug (avc_generic.cpp)[ 265] fire: no response
00826457446: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826457492: Debug (devicemanager.cpp)[ 951] getDriverForDeviceDo: Trying Oxford FW90x...
00826457535: Debug (devicemanager.cpp)[ 966] getDriverForDeviceDo: Trying Generic AV/C...
SubUnitInfoCmd:
  Request:
    0:	01 ff 31 07  ff ff ff ff 
    0:	0x01	AVCCommand ctype ('status')
    1:	0xff	AVCCommand subunit (subunit_type = 31, subunit_id = 7)
    2:	0x31	AVCCommand opcode
    3:	0x07	SubUnitInfoCmd page and extension_code
    4:	0xff	SubUnitInfoCmd subunit_type and max_subunit_ID
    5:	0xff	SubUnitInfoCmd subunit_type and max_subunit_ID
    6:	0xff	SubUnitInfoCmd subunit_type and max_subunit_ID
    7:	0xff	SubUnitInfoCmd subunit_type and max_subunit_ID

00826457763: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826457815: Debug (ieee1394service.cpp)[ 795] doFcpTransactionTry: could not start FCP listen (err=-1, errno=114)
00826457887: Debug (ieee1394service.cpp)[ 746] doFcpTransaction: FCP transaction try 0 failed
00826461337: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8055fa0, Transmit) Execute
00826461387: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826461448: Debug (ieee1394service.cpp)[ 795] doFcpTransactionTry: could not start FCP listen (err=-1, errno=114)
00826461483: Debug (ieee1394service.cpp)[ 746] doFcpTransaction: FCP transaction try 1 failed
00826465326: Error (ieee1394service.cpp)[ 750] doFcpTransaction: FCP transaction didn't succeed in 2 tries
00826465360: Warning (ieee1394service.cpp)[ 725] transactionBlock: FCP transaction failed
00826465405: Debug (avc_generic.cpp)[ 265] fire: no response
00826465436: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826465480: Error (avc_avdevice.cpp)[  88] probe: Subunit info command failed
00826465517: Debug (devicemanager.cpp)[ 973] getDriverForDeviceDo: Trying Motu...
00826465562: Debug (devicemanager.cpp)[ 980] getDriverForDeviceDo: Trying Dice...
00826465596: Debug (devicemanager.cpp)[1029] getDriverForDevice:  device not supported...
00826465656: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0x80534b8) lock
00826465690: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0x80534b8) unlock
00826465736: Debug (devicemanager.cpp)[ 665] discover: Discovery finished...
00826465779: Debug (devicemanager.cpp)[1170] showDeviceInfo: ===== Device Manager =====
00826465829: Debug (Element.cpp)[ 121] show: Element DeviceManager
00826465865: Debug (devicemanager.cpp)[1178] showDeviceInfo: --- IEEE1394 Service  0 ---
00826465921: Debug (ieee1394service.cpp)[1528] show: Port:  0
00826465960: Debug (ieee1394service.cpp)[1529] show:  Name: ohci1394
00826466004: Debug (ieee1394service.cpp)[1531] show:  CycleTimerHelper: 0x8053520, IsoManager: 0x80534e0, WatchDog: 0x80536b0
00826466039: Debug (ieee1394service.cpp)[1536] show:  Time: 01231704189 (050s 0945cy 1149ticks)
Iso handler info:
Dumping IsoHandlerManager Stream handler information...
 State: 2
00826466182: Debug (PosixMutex.cpp)[ 180] Unlock: (DEVLST, 0x80525d8) unlock
00826466261: Debug (Configuration.cpp)[ 138] save: Not saving temporary config file: temporary
00826466304: Debug (Configuration.cpp)[ 135] save: Not saving readonly config file: /usr/local/share/libffado/configuration
00826466346: Debug (PosixMutex.cpp)[  94] Lock: (DEVBR, 0x8052618) lock
00826466378: Debug (PosixMutex.cpp)[  94] Lock: (DEVLST, 0x80525d8) lock
00826466418: Debug (PosixMutex.cpp)[ 180] Unlock: (DEVLST, 0x80525d8) unlock
00826466542: Debug (PosixMutex.cpp)[ 180] Unlock: (DEVBR, 0x8052618) unlock
00826466617: Debug (IsoHandlerManager.cpp)[1068] stopHandlers: enter...
00826466658: Debug (IsoHandlerManager.cpp)[ 936] pruneHandlers: enter...
00826466723: Debug (PosixThread.cpp)[ 190] Stop: (ISOXMT) Stop 0x80560c0 (thread: 0xb3cb9b90)
00826466760: Debug (PosixMutex.cpp)[  94] Lock: (ISOXMT, 0x80560e8) lock
00826473332: Debug (IsoHandlerManager.cpp)[ 197] Execute: (0x8056110, Receive) Execute
00826473386: Debug (PosixThread.cpp)[  90] ThreadHandler: (ISOXMT) ThreadHandler: exit 0x80560c0
00826473479: Debug (PosixMutex.cpp)[ 180] Unlock: (ISOXMT, 0x80560e8) unlock
00826473523: Debug (PosixThread.cpp)[ 197] Stop: (ISOXMT) Stopped 0x80560c0 (thread: (nil))
00826473577: Debug (PosixThread.cpp)[ 190] Stop: (ISORCV) Stop 0x8056230 (thread: 0xb34b8b90)
00826473612: Debug (PosixMutex.cpp)[  94] Lock: (ISORCV, 0x8056258) lock
00826485326: Debug (PosixThread.cpp)[  90] ThreadHandler: (ISORCV) ThreadHandler: exit 0x8056230
00826485387: Debug (PosixMutex.cpp)[ 180] Unlock: (ISORCV, 0x8056258) unlock
00826485432: Debug (PosixThread.cpp)[ 197] Stop: (ISORCV) Stopped 0x8056230 (thread: (nil))
00826485483: Debug (PosixThread.cpp)[ 190] Stop: (CTRHLP) Stop 0x8055e70 (thread: 0xb44bab90)
00826485529: Debug (PosixMutex.cpp)[  94] Lock: (CTRHLP, 0x8055e98) lock
00826609333: Debug (CycleTimerHelper.cpp)[ 357] Execute:  (0x8053520) back...
00826609429: Debug (CycleTimerHelper.cpp)[ 373] Execute: (0x8053520) reading cycle timer register...
00826609479: Debug (PosixMutex.cpp)[  94] Lock: (CTRUPD, 0x8053688) lock
00826609529: Debug (CycleTimerHelper.cpp)[ 592] Execute: (0x8053520) CTR DIFF: HW 1235233550 - DLL 1235233556 = -000000006 (lead)
00826609567: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRUPD, 0x8053688) unlock
00826609608: Debug (PosixThread.cpp)[  90] ThreadHandler: (CTRHLP) ThreadHandler: exit 0x8055e70
00826609668: Debug (PosixMutex.cpp)[ 180] Unlock: (CTRHLP, 0x8055e98) unlock
00826609713: Debug (PosixThread.cpp)[ 197] Stop: (CTRHLP) Stopped 0x8055e70 (thread: (nil))
00826609757: Debug (ieee1394service.cpp)[1232] remBusResetHandler: Removing busreset handler (0x80563f8)
00826609801: Debug (ieee1394service.cpp)[1244] remBusResetHandler:  not found
00826609876: Debug (PosixThread.cpp)[ 190] Stop: (BUSRST) Stop 0x8055ad8 (thread: 0xb5cbdb90)
00826609922: Debug (PosixMutex.cpp)[  94] Lock: (BUSRST, 0x8055b00) lock
00826613336: Debug (PosixThread.cpp)[  90] ThreadHandler: (BUSRST) ThreadHandler: exit 0x8055ad8
00826613410: Debug (PosixMutex.cpp)[ 180] Unlock: (BUSRST, 0x8055b00) unlock
00826613446: Debug (PosixThread.cpp)[ 197] Stop: (BUSRST) Stopped 0x8055ad8 (thread: (nil))
00826613506: Debug (PosixThread.cpp)[ 190] Stop: (ARMSTD) Stop 0x8055b60 (thread: 0xb54bcb90)
00826613540: Debug (PosixMutex.cpp)[  94] Lock: (ARMSTD, 0x8055b88) lock
00826617332: Debug (PosixThread.cpp)[  90] ThreadHandler: (ARMSTD) ThreadHandler: exit 0x8055b60
00826617448: Debug (PosixMutex.cpp)[ 180] Unlock: (ARMSTD, 0x8055b88) unlock
00826617507: Debug (PosixThread.cpp)[ 197] Stop: (ARMSTD) Stopped 0x8055b60 (thread: (nil))
00826617562: Debug (PosixThread.cpp)[ 190] Stop: (ARMRT) Stop 0x8055be8 (thread: 0xb4cbbb90)
00826617604: Debug (PosixMutex.cpp)[  94] Lock: (ARMRT, 0x8055c10) lock
00826621334: Debug (PosixThread.cpp)[  90] ThreadHandler: (ARMRT) ThreadHandler: exit 0x8055be8
00826621414: Debug (PosixMutex.cpp)[ 180] Unlock: (ARMRT, 0x8055c10) unlock
00826621455: Debug (PosixThread.cpp)[ 197] Stop: (ARMRT) Stopped 0x8055be8 (thread: (nil))
00826621522: Debug (PosixThread.cpp)[ 174] Kill: (WDGCHK) Kill 0x80537a8 (thread: 0xb64beb90)
00826621790: Debug (PosixMutex.cpp)[  94] Lock: (WDGCHK, 0x80537d0) lock
00826621887: Debug (PosixMutex.cpp)[ 180] Unlock: (WDGCHK, 0x80537d0) unlock
00826621928: Debug (PosixThread.cpp)[ 180] Kill: (WDGCHK) Killed 0x80537a8 (thread: 0xb64beb90)
00826621975: Debug (PosixThread.cpp)[ 174] Kill: (WDGHBT) Kill 0x8053720 (thread: 0xb6cbfb90)
00826622090: Debug (PosixMutex.cpp)[  94] Lock: (WDGHBT, 0x8053748) lock
00826622166: Debug (PosixMutex.cpp)[ 180] Unlock: (WDGHBT, 0x8053748) unlock
00826622203: Debug (PosixThread.cpp)[ 180] Kill: (WDGHBT) Killed 0x8053720 (thread: 0xb6cbfb90)
00826622452: Debug (test-ffado.cpp)[ 190] exitfunction: Debug output flushed...
no message buffer overruns

------=_Part_105409_294723580.1249233090825--



