Date: Sun, 5 Aug 2007 12:15:36 +0200
From: Andreas Klauer <Andreas.Klauer@metamorpher.de>
Subject: Re: fw-sbp2 login troubles (was Re: linux1394-2.6.git maintenance
	note)
Message-ID: <20070805101536.GA7893@EIS>
References: <46ACE527.1060408@s5r6.in-berlin.de> <20070729202532.GA8001@EIS>
	<46AD06A0.9050906@s5r6.in-berlin.de> <20070729215158.GA9479@EIS>
MIME-Version: 1.0
In-Reply-To: <20070729215158.GA9479@EIS>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Jul 29, 2007 at 11:51:58PM +0200, Andreas Klauer wrote:
> On Sun, Jul 29, 2007 at 11:29:04PM +0200, Stefan Richter wrote:
> > Unpatched 2.6.22 won't be able to get into fw2.1 LUN 0001 (the CD-ROM),
> > but did you test it with the LUN 0 (HDD)?
> 
> I'll test unpatched kernel as soon as I find the time, maybe tomorrow. 

Bit late, but... pretty much the same happens in unpatched 2.6.22.1:

Turning the device on (ALI controller), system becomes unresponsive:
[  152.371903] scsi3 : SBP-2 IEEE-1394
[  152.371959] scsi4 : SBP-2 IEEE-1394
[  152.371981] firewire_core: created new fw device fw2 (4 config rom retries)
[  154.368825] firewire_sbp2: orb reply timed out, rcode=0x11
[  156.366138] firewire_sbp2: orb reply timed out, rcode=0x11
[  156.366145] firewire_core: phy config: card 0, new root=ffc0, gap_count=5
[  156.369161] firewire_sbp2: management write failed, rcode 0x13
[  158.563182] firewire_sbp2: orb reply timed out, rcode=0x11
[  160.560540] firewire_sbp2: orb reply timed out, rcode=0x11
[  162.557809] firewire_sbp2: orb reply timed out, rcode=0x11
[  164.555121] firewire_sbp2: orb reply timed out, rcode=0x11
[  166.552435] firewire_sbp2: orb reply timed out, rcode=0x11
[  168.549748] firewire_sbp2: orb reply timed out, rcode=0x11
[  170.547062] firewire_sbp2: orb reply timed out, rcode=0x11
[  172.544374] firewire_sbp2: orb reply timed out, rcode=0x11
[  174.541688] firewire_sbp2: orb reply timed out, rcode=0x11
[  176.539001] firewire_sbp2: orb reply timed out, rcode=0x11
[  178.536315] firewire_sbp2: orb reply timed out, rcode=0x11
[  178.536319] firewire_sbp2: failed to login to fw2.1
[  180.533627] firewire_sbp2: orb reply timed out, rcode=0x11
[  180.533631] firewire_sbp2: failed to login to fw2.0

Pulling the plug:
[  217.985098] firewire_sbp2: management write failed, rcode 0x13
[  217.985138] firewire_sbp2: removed sbp2 unit fw2.0
[  217.985180] firewire_sbp2: management write failed, rcode 0x13
[  217.985199] firewire_sbp2: removed sbp2 unit fw2.1

Plugging into the Audigy controller:
[  223.584990] firewire_core: phy config: card 1, new root=ffc1, gap_count=5
[  224.089555] scsi5 : SBP-2 IEEE-1394
[  224.089614] scsi6 : SBP-2 IEEE-1394
[  224.089634] firewire_core: created new fw device fw2 (0 config rom retries)
[  224.093840] firewire_sbp2: logged in to sbp2 unit fw2.0 (0 retries)
[  224.093844] firewire_sbp2:  - management_agent_address:    0xfffff0030000
[  224.093846] firewire_sbp2:  - command_block_agent_address: 0xfffff0100000
[  224.093848] firewire_sbp2:  - status write address:        0x000100000000
[  224.096382] scsi 5:0:0:0: Direct-Access-RBC ST380021 A                3.75 PQ: 0 ANSI: 4
[  224.109026] sd 5:0:0:0: [sde] 156301488 512-byte hardware sectors (80026 MB)
[  224.109410] sd 5:0:0:0: [sde] Write Protect is off
[  224.109414] sd 5:0:0:0: [sde] Mode Sense: 11 00 00 00
[  224.110229] sd 5:0:0:0: [sde] Write cache: enabled, read cache: enabled, doesn't support DPO or FUA
[  224.111504] sd 5:0:0:0: [sde] 156301488 512-byte hardware sectors (80026 MB)
[  224.111896] sd 5:0:0:0: [sde] Write Protect is off
[  224.111900] sd 5:0:0:0: [sde] Mode Sense: 11 00 00 00
[  224.112663] sd 5:0:0:0: [sde] Write cache: enabled, read cache: enabled, doesn't support DPO or FUA
[  224.112669]  sde: sde1
[  224.121023] sd 5:0:0:0: [sde] Attached SCSI disk
[  224.121063] sd 5:0:0:0: Attached scsi generic sg4 type 14
[  224.124905] firewire_sbp2: error status: 0:4
[  224.327374] firewire_sbp2: error status: 0:4
[  224.530156] firewire_sbp2: error status: 0:4
[  224.732929] firewire_sbp2: error status: 0:4
[  224.935714] firewire_sbp2: error status: 0:4
[  225.138254] firewire_sbp2: error status: 0:4
[  225.138256] firewire_sbp2: failed to login to fw2.1

Turning off the device:
[  407.296356] firewire_sbp2: management write failed, rcode 0x13
[  407.296512] sd 5:0:0:0: [sde] Synchronizing SCSI cache
[  407.298030] sd 5:0:0:0: [sde] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
[  407.298121] firewire_sbp2: removed sbp2 unit fw2.0
[  407.298167] firewire_sbp2: management write failed, rcode 0x13
[  407.298187] firewire_sbp2: removed sbp2 unit fw2.1

> I tested it some time ago when only one device was detected, but am 
> unsure with which controller I tested it.

Apparently it was the old controller I tested with before.
I don't seem to have much luck with the controllers I buy... ;-)
 
Regards
Andreas Klauer



