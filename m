Subject: Re: SBP-2 device stopped working after 2.6.0-test1
From: Jurgen Kramer <gtm.kramer@inter.nl.net>
In-Reply-To: <20040110203652.GH31486@phunnypharm.org>
References: <1073749526.9018.10.camel@paragon.slim>
	 <20040110203652.GH31486@phunnypharm.org>
Message-Id: <1073776950.9033.2.camel@paragon.slim>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 10 15:21:00 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

I tried that with the same results. I can only see one of my two
enclosures. This is with current cvs:

Jan 11 00:17:35 paragon kernel: ohci1394: $Rev: 1088 $ Ben Collins
<bcollins@debian.org>
Jan 11 00:17:35 paragon kernel: ohci1394: fw-host0: OHCI-1394 1.0 (PCI):
IRQ=[20]  MMIO=[feaff800-feafffff]  Max Packet=[2048]
Jan 11 00:17:35 paragon kernel: ohci1394: fw-host1: OHCI-1394 1.1 (PCI):
IRQ=[20]  MMIO=[feaff000-feaff7ff]  Max Packet=[2048]
Jan 11 00:18:29 paragon kernel: sbp2: $Rev: 1085 $ Ben Collins
<bcollins@debian.org>
Jan 11 00:19:05 paragon kernel: scsi2 : SCSI emulation for IEEE-1394
SBP-2 Devices
Jan 11 00:19:26 paragon kernel: ieee1394: sbp2: Error logging into SBP-2
device - login timed-out
Jan 11 00:19:45 paragon kernel: ieee1394: Node 0-01:1023 has
non-standard ROM format (0 quads), cannot parse
Jan 11 00:20:06 paragon kernel: ieee1394: sbp2: Error logging into SBP-2
device - login timed-out
Jan 11 00:20:06 paragon kernel: scsi3 : SCSI emulation for IEEE-1394
SBP-2 Devices
Jan 11 00:20:07 paragon kernel: ieee1394: sbp2: Logged into SBP-2 device
Jan 11 00:20:07 paragon kernel: ieee1394: sbp2: Node 0-01:1023: Max
speed [S400] - Max payload [2048]
Jan 11 00:20:07 paragon kernel:   Vendor: IomintSA  Model:
MCE3130AP-MO1300  Rev: 0011
Jan 11 00:20:07 paragon kernel:   Type:   Optical
Device                     ANSI SCSI revision: 02

There's something odd going on, I'll keep digging.

Jurgen




