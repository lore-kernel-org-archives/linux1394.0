Subject: Re: MacAlly external HD enclosure not working
References: <4D3D01EC-F625-11D8-95B1-00039303BE58@s5r6.in-berlin.de>
	<9cf7jrn75ga.fsf@rogue.ncsl.nist.gov>
	<20040825085348.5973a8f7.hvilleneuve@cvds.com>
From: Ian Soboroff <ian.soboroff@nist.gov>
In-Reply-To: <20040825085348.5973a8f7.hvilleneuve@cvds.com> (Hugo Villeneuve's
	message of "Wed, 25 Aug 2004 08:53:48 -0400")
Message-ID: <9cfr7pv5p3e.fsf@rogue.ncsl.nist.gov>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Aug 25 06:24:02 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hugo Villeneuve <hvilleneuve@cvds.com>
Cc: linux1394-devel@lists.sourceforge.net

Hm.  The enclosure works now.

My laptop was freshly booted into Arjanv's 2.6.8-1.525 kernel.  I
powered up the drive and connected it to the Firewire port so I could
run the fwcrv utility.  It was recognized right away:

ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0030e001e0000582]
ieee1394: Node changed: 0-00:1023 -> 0-01:1023
sbp2: $Rev: 1219 $ Ben Collins <bcollins@debian.org>
scsi0 : SCSI emulation for IEEE-1394 SBP-2 Devices
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [2048]
  Vendor: WDC WD25  Model: 00JB-00EVA0       Rev: 15.0
  Type:   Direct-Access                      ANSI SCSI revision: 06
SCSI device sda: 488397168 512-byte hdwr sectors (250059 MB)
sda: asking for cache data failed
sda: assuming drive cache: write through
 sda: unknown partition table
Attached scsi disk sda at scsi0, channel 0, id 0, lun 0
Attached scsi generic sg0 at scsi0, channel 0, id 0, lun 0,  type 0

I wonder if this drive has issues if it's switched from USB to
Firewire will still powered up.  I was certainly doing that while
trying to see how best to connect it.

Here are the CSR ROM vitals from gscanbus:

CSR ROM Info
------------
GUID: 0x0030E001E0000582
Node Capabilities: 0x000083C0
Vendor ID: 0x000030E0
Unit Spec ID: 0x0000609E
Unit SW Version: 0x00010483
Model ID: 0x00000001
Nr. Textual Leafes: 2

Vendor:  OXFORD SEMICONDUCTOR LTD.
Textual Leafes: 
PI-002  
OXFW911 

If I get a chance I'll see if I can't get a reproducible test case (so
I can see if it's a MacAlly bug or a Linux one).

Thanks for all your suggestions!
Ian






