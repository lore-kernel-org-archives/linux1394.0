Date: Thu, 30 Aug 2007 01:48:39 +0200
From: Andreas Klauer <Andreas.Klauer@metamorpher.de>
Subject: Re: fw-sbp2 login troubles
Message-ID: <20070829234839.GA8184@EIS>
References: <46ACE527.1060408@s5r6.in-berlin.de> <20070729202532.GA8001@EIS>
	<46AD06A0.9050906@s5r6.in-berlin.de>
	<20070729215158.GA9479@EIS> <20070805101536.GA7893@EIS>
	<46BD6D2C.8000509@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <46BD6D2C.8000509@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, Aug 11, 2007 at 10:02:52AM +0200, Stefan Richter wrote:
> Well, you can see it this way:  The ALi controller is more successful to
> expose some bug in the new drivers.

Heh ;)

> The system becoming unresponsive is a side effect of a serious flaw in
> fw-sbp2:  It uses a central kernel thread (the events thread) to execute
> work packages, and these work packages sleep for a long time as soon as
> there is the slightest trouble.

I tested again with the 2.6.22_ieee1394_v557.patch.bz2.
Turned it on and off again twice; dmesg output below.

The unresponsiveness is gone during the 'orb reply timed out' part, 
however when turning the device off, the system hangs until the 
'released fw2.1' message appears, so maybe there is still a big lock 
in place?

The hang upon turning the device off also occurs when using the 
Creative Audigy Controller (which detects the devices fine though).
There are also timeouts for this controller when turning the device 
off but this could be normal (since the device is turned off after all).

It would be nice if ALi detected the devices too... ;-)

ALi Corporation M5253 P1394 OHCI 1.1 Controller:
---- 8< ----
[  139.875749] scsi3 : SBP-2 IEEE-1394
[  139.875827] scsi4 : SBP-2 IEEE-1394
[  139.875851] firewire_core: created new fw device fw2 (4 config rom retries, S400)
[  139.875855] firewire_core: phy config: card 0, new root=ffc0, gap_count=5
[  141.872414] firewire_sbp2: orb reply timed out, rcode=0x11
[  143.869609] firewire_sbp2: orb reply timed out, rcode=0x11
[  145.866801] firewire_sbp2: orb reply timed out, rcode=0x11
[  147.863995] firewire_sbp2: orb reply timed out, rcode=0x11
[  149.861187] firewire_sbp2: orb reply timed out, rcode=0x11
[  151.858382] firewire_sbp2: orb reply timed out, rcode=0x11
[  153.855575] firewire_sbp2: orb reply timed out, rcode=0x11
[  155.852768] firewire_sbp2: orb reply timed out, rcode=0x11
[  157.849962] firewire_sbp2: orb reply timed out, rcode=0x11
[  159.847153] firewire_sbp2: orb reply timed out, rcode=0x11
[  161.844346] firewire_sbp2: orb reply timed out, rcode=0x11
[  161.844353] firewire_sbp2: failed to login to fw2.0 LUN 0000
[  163.841540] firewire_sbp2: orb reply timed out, rcode=0x11
[  163.841546] firewire_sbp2: failed to login to fw2.1 LUN 0001
[  182.019992] firewire_sbp2: orb reply timed out, rcode=0x11
[  182.020058] firewire_sbp2: released fw2.1
[  217.524248] firewire_core: phy config: card 0, new root=ffc1, gap_count=5
[  229.210004] firewire_core: phy config: card 0, new root=ffc1, gap_count=5
[  230.012047] scsi5 : SBP-2 IEEE-1394
[  230.012115] scsi6 : SBP-2 IEEE-1394
[  230.012148] firewire_core: created new fw device fw2 (4 config rom retries, S400)
[  232.008739] firewire_sbp2: orb reply timed out, rcode=0x11
[  234.005933] firewire_sbp2: orb reply timed out, rcode=0x11
[  236.003125] firewire_sbp2: orb reply timed out, rcode=0x11
[  238.000319] firewire_sbp2: orb reply timed out, rcode=0x11
[  239.997511] firewire_sbp2: orb reply timed out, rcode=0x11
[  241.994705] firewire_sbp2: orb reply timed out, rcode=0x11
[  243.991898] firewire_sbp2: orb reply timed out, rcode=0x11
[  245.989091] firewire_sbp2: orb reply timed out, rcode=0x11
[  247.986286] firewire_sbp2: orb reply timed out, rcode=0x11
[  249.983480] firewire_sbp2: orb reply timed out, rcode=0x11
[  251.980673] firewire_sbp2: orb reply timed out, rcode=0x11
[  251.980679] firewire_sbp2: failed to login to fw2.0 LUN 0000
[  253.977866] firewire_sbp2: orb reply timed out, rcode=0x11
[  253.977872] firewire_sbp2: failed to login to fw2.1 LUN 0001
[  273.916849] firewire_sbp2: orb reply timed out, rcode=0x11
[  273.916908] firewire_sbp2: released fw2.0
[  275.914036] firewire_sbp2: orb reply timed out, rcode=0x11
[  275.914103] firewire_sbp2: released fw2.1
---- 8< ----

Creative Labs SB Audigy FireWire Port:
---- 8< ----
[  689.129929] firewire_core: phy config: card 1, new root=ffc1, gap_count=5
[  690.056491] scsi7 : SBP-2 IEEE-1394
[  690.056577] scsi8 : SBP-2 IEEE-1394
[  690.056604] firewire_core: created new fw device fw2 (4 config rom retries, S400)
[  690.060755] firewire_sbp2: logged in to fw2.0 LUN 0000 (0 retries)
[  690.063262] scsi 7:0:0:0: Direct-Access-RBC ST380021 A                3.75 PQ: 0 ANSI: 4
[  690.076802] sd 7:0:0:0: [sde] 156301488 512-byte hardware sectors (80026 MB)
[  690.077210] sd 7:0:0:0: [sde] Write Protect is off
[  690.077214] sd 7:0:0:0: [sde] Mode Sense: 11 00 00 00
[  690.078015] sd 7:0:0:0: [sde] Write cache: enabled, read cache: enabled, doesn't support DPO or FUA
[  690.079362] sd 7:0:0:0: [sde] 156301488 512-byte hardware sectors (80026 MB)
[  690.079760] sd 7:0:0:0: [sde] Write Protect is off
[  690.079764] sd 7:0:0:0: [sde] Mode Sense: 11 00 00 00
[  690.080579] sd 7:0:0:0: [sde] Write cache: enabled, read cache: enabled, doesn't support DPO or FUA
[  690.080584]  sde: sde1
[  690.082794] sd 7:0:0:0: [sde] Attached SCSI disk
[  690.082838] sd 7:0:0:0: Attached scsi generic sg4 type 14
[  690.087174] firewire_sbp2: logged in to fw2.1 LUN 0001 (0 retries)
[  690.104091] scsi 8:0:0:1: CD-ROM            _NEC     DVD_RW ND-1300A  1.0C PQ: 0 ANSI: 0
[  690.124376] sr0: scsi3-mmc drive: 40x/40x writer cd/rw xa/form2 cdda tray
[  690.124443] sr 8:0:0:1: Attached scsi CD-ROM sr0
[  690.124480] sr 8:0:0:1: Attached scsi generic sg5 type 5
[  810.372467] kjournald starting.  Commit interval 5 seconds
[  810.380250] EXT3 FS on sde1, internal journal
[  810.380258] EXT3-fs: mounted filesystem with ordered data mode.
[ 1011.351128] sd 7:0:0:0: [sde] Synchronizing SCSI cache
[ 1011.353281] sd 7:0:0:0: [sde] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
[ 1013.350161] firewire_sbp2: orb reply timed out, rcode=0x11
[ 1013.350224] firewire_sbp2: released fw2.0
[ 1015.349401] firewire_sbp2: orb reply timed out, rcode=0x11
[ 1015.349465] firewire_sbp2: released fw2.1
---- 8< ----

Regards
Andreas Klauer



