Subject: Re: Fw: [PROBLEM] 2.6.1-mm4 ohci1394 oops
From: Jurgen Kramer <gtm.kramer@inter.nl.net>
In-Reply-To: <20040117165712.GG611@phunnypharm.org>
References: <20040116152441.5c73a6e7.akpm@osdl.org>
	 <1074296690.11355.4.camel@paragon.slim>
	 <20040116230459.GH1159@phunnypharm.org>
	 <1074333271.10071.4.camel@paragon.slim>
	 <20040117144855.GB611@phunnypharm.org>
	 <20040117165712.GG611@phunnypharm.org>
Message-Id: <1074366031.10549.3.camel@paragon.slim>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 17 10:59:00 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net

On Sat, 2004-01-17 at 17:57, Ben Collins wrote:
> On Sat, Jan 17, 2004 at 09:48:55AM -0500, Ben Collins wrote:
> > > I have currently attached 3 devices to one of the fw controller but they
> > > are not seen. If I try gscanbus I get:
> > 
> > Seems the last commit caused the problem you are seeing. I can atleast
> > reproduce this one (I can't reproduce the crashes and lockups other
> > people are seeing).
> 
> Fixed in SVN. I'm going to push to Linus aswell.

It is a bit better now but not as it should be:

ohci1394: $Rev: 1103 $ Ben Collins <bcollins@debian.org>
ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[20] 
MMIO=[feaff800-feafffff]  Max Packet=[2048]
ohci1394: fw-host1: OHCI-1394 1.1 (PCI): IRQ=[20] 
MMIO=[feaff000-feaff7ff]  Max Packet=[2048]
ieee1394: ConfigROM quadlet transaction error for node 0-00:1023
ieee1394: Node added: ID:BUS[0-01:1023]  GUID[0030e00050000aa0]
ieee1394: The root node is not cycle master capable; selecting a new
root node and resetting...
ieee1394: ConfigROM quadlet transaction error for node 0-01:1023
ieee1394: The root node is not cycle master capable; selecting a new
root node and resetting...
ieee1394: ConfigROM quadlet transaction error for node 0-01:1023
ieee1394: The root node is not cycle master capable; selecting a new
root node and resetting...
ieee1394: ConfigROM quadlet transaction error for node 0-01:1023
ieee1394: The root node is not cycle master capable; selecting a new
root node and resetting...
ieee1394: ConfigROM quadlet transaction error for node 0-01:1023
ieee1394: The root node is not cycle master capable; selecting a new
root node and resetting...
ieee1394: ConfigROM quadlet transaction error for node 0-01:1023
ieee1394: The root node is not cycle master capable; selecting a new
root node and resetting...
ieee1394: Stopping reset loop for IRM sanity
sbp2: $Rev: 1103 $ Ben Collins <bcollins@debian.org>
scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices
ieee1394: ConfigROM quadlet transaction error for node 1-01:1023
ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
ieee1394: The root node is not cycle master capable; selecting a new
root node and resetting...
ieee1394: ConfigROM quadlet transaction error for node 1-01:1023
ieee1394: The root node is not cycle master capable; selecting a new
root node and resetting...
ieee1394: ConfigROM quadlet transaction error for node 1-01:1023
ieee1394: The root node is not cycle master capable; selecting a new
root node and resetting...
ieee1394: ConfigROM quadlet transaction error for node 1-01:1023
ieee1394: The root node is not cycle master capable; selecting a new
root node and resetting...
ieee1394: ConfigROM quadlet transaction error for node 1-01:1023
ieee1394: The root node is not cycle master capable; selecting a new
root node and resetting...
ieee1394: ConfigROM quadlet transaction error for node 1-01:1023
ieee1394: The root node is not cycle master capable; selecting a new
root node and resetting...
ieee1394: Stopping reset loop for IRM sanity
ieee1394: sbp2: Error logging into SBP-2 device - login timed-out

Jurgen






