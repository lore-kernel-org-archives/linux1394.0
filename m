Date: Thu, 26 Jul 2007 01:46:00 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [RFC PATCH 5/6] firewire: fw-sbp2: add support for multiple
	logical units per target
In-Reply-To: <tkrat.da1ec43685b0b9af@s5r6.in-berlin.de>
Message-ID: <tkrat.2a9a10c4c3df0e58@s5r6.in-berlin.de>
References: <tkrat.5b5d4afd766f775e@s5r6.in-berlin.de>
	<tkrat.794e8bbb5708ce25@s5r6.in-berlin.de>
	<tkrat.e500fa98795b04c4@s5r6.in-berlin.de>
	<tkrat.82323335e79ef020@s5r6.in-berlin.de>
	<tkrat.4a384a827862d721@s5r6.in-berlin.de>
	<tkrat.da1ec43685b0b9af@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>

I wrote:
> This makes multiple logical units on a single target accessible to
> fw-sbp2.  Successfully tested with the IOI FWB-IDE01AB dual LU bridge.

Incidentally, the IOI FWB-IDE01AB puts its two LUs into separate unit
directories:
	root directory
		unit directory 0
			logical unit number entry
		unit directory 1
			logical unit number entry

So there are in fact two separate SBP-2 targets presented, each being a
single-LU target.  Nevertheless, fw-sbp2 was unable to access the second
target before this patch because it always only tried to log in into
LUN 0000.  This worked for the 1st target, but not for the 2nd, because
it's LUN is 0001, which is AFAIR contrary to the specs.

With this patch I get this dmesg:

    firewire_core: phy config: card 0, new root=ffc1, gap_count=5
    firewire_sbp2: Workarounds for node fw2.0: 0x2 (firmware_revision 0x000241, model_id 0x000000)
    firewire_sbp2: Workarounds for node fw2.1: 0x2 (firmware_revision 0x000241, model_id 0x000000)
    firewire_core: created new fw device fw2 (0 config rom retries, S800)
    firewire_sbp2: logged in to sbp2 unit fw2.0 LUN 0000 (0 retries)
    firewire_sbp2:  - management_agent_address:    0xfffff0010020
    firewire_sbp2:  - command_block_agent_address: 0xfffff0010000
    firewire_sbp2:  - status write address:        0x000100000000
    scsi 15:0:3:0: Direct-Access	 IOI	  SV1204H	   2.41 PQ: 0 ANSI: 0
    sd 15:0:3:0: [sdd] 234493056 512-byte hardware sectors (120060 MB)
    sd 15:0:3:0: [sdd] Write Protect is off
    sd 15:0:3:0: [sdd] Mode Sense: 86 0b 00 02
    sd 15:0:3:0: [sdd] Missing header in MODE_SENSE response
    sd 15:0:3:0: [sdd] Write cache: enabled, read cache: enabled, doesn't support DPO or FUA
    sd 15:0:3:0: [sdd] 234493056 512-byte hardware sectors (120060 MB)
    sd 15:0:3:0: [sdd] Write Protect is off
    sd 15:0:3:0: [sdd] Mode Sense: 86 0b 00 02
    sd 15:0:3:0: [sdd] Missing header in MODE_SENSE response
    sd 15:0:3:0: [sdd] Write cache: enabled, read cache: enabled, doesn't support DPO or FUA
    sdd: sdd1
    sd 15:0:3:0: [sdd] Attached SCSI disk
    sd 15:0:3:0: Attached scsi generic sg3 type 0
    firewire_sbp2: logged in to sbp2 unit fw2.1 LUN 0001 (0 retries)
    firewire_sbp2:  - management_agent_address:    0xfffff0010020
    firewire_sbp2:  - command_block_agent_address: 0xfffff0010040
    firewire_sbp2:  - status write address:        0x000100000100
    scsi 15:0:4:1: CD-ROM		 HL-DT-ST CD-ROM GCR-8520B 1.00 PQ: 0 ANSI: 0 CCS
    sr0: scsi3-mmc drive: 52x/52x cd/rw xa/form2 cdda tray
    sr 15:0:4:1: Attached scsi CD-ROM sr0
    sr 15:0:4:1: Attached scsi generic sg4 type 5

So even though there are two targets, they share the management agent
address.

"EUI-64:Directory ID:LUN" look like this:

$ cat /sys/bus/scsi/devices/*/ieee1394_id
00027a0e010020c2:00042c:0000
00027a0e010020c2:000460:0001

-- 
Stefan Richter
-=====-=-=== -=== ==-=-
http://arcgraph.de/sr/




