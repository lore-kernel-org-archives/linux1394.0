Message-ID: <4210D71F.9060202@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: Kernel lockup when plugging device after wire
References: <200502141137.37835.fcartegnie@nordnet.fr>
In-Reply-To: <200502141137.37835.fcartegnie@nordnet.fr>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 14 09:06:48 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Francois Cartegnie wrote:
> I just plugged only the firewire wire, then I got error
> messages :
> Feb 13 11:40:43 xxx kernel: ohci1394_0: Unrecoverable
> error!
> Feb 13 11:40:43 xxx kernel: ohci1394_0: Async Req Tx
> Context died: ctrl[ffffffff] cmdptr[ffffffff]
[...]
> Later, when plugging/switching on a device, the kernel
> locked up.

The cable and/or physical FireWire interface of your PC is obviously
defective. Normally, if a cable is plugged in without anything else,
there should nothing be signalled from the physical interface to the
link layer chip (OHCI chip). Therefore software could never become aware
of that.

Or did the "unrecoverable error" in fact already appear when the
ohci1394 driver was loaded, without attached cable? In this case, there
is either a problem with the PCI subsystem (funky notebook mainboard?)
or there is something very wrong with the 1394 drivers revision of your
kernel.
-- 
Stefan Richter
-=====-=-=-= --=- -===-
http://arcgraph.de/sr/



