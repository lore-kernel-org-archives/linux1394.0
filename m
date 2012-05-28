Date: Mon, 28 May 2012 09:39:00 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 1/3 v2 RFC] firewire: ohci: handle register access
	failure in SClk domain
Message-ID: <20120528093900.21d5cfc5@stein>
In-Reply-To: <20120528020632.48b4db20@stein>
References: <20120527171402.4085250a@stein> <20120527171524.0592eb78@stein>
	<4FC25F00.3040409@ladisch.de> <20120528020632.48b4db20@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Ayan George <ayan.george@canonical.com>, linux1394-devel@lists.sourceforge.net, "Jennifer Li (TP)" <Jennifer.Li@o2micro.com>

On May 28 Stefan Richter wrote:
> By the way, given that the Dells with O2Micro chip pretend to never ever
> get the SClk signal on if it wasn't already on by lucky accident:  Maybe
> we should repeat writing 1 into HCControlSet.LPS.

Or an even crazier idea:  In e.g. 5 or 10 seconds intervals, run
ohci_enable() and read IsochronousCycleTimer and IntEventSet.regAccessFail
in it.  If the latter is on, shut the link down again with something akin
to pci_remove(), and go back into the loop.  If regAccessFail is off,
proceed to let firewire-core use the link.

The effect should be that the link is switched on and off again until the
user plugs another 1394 PHY in before an ohci_enable() happens.  Which so
far is the only known, reproducible way to get the PHY-link interface
operational.

--------

Apparently there are more ways:
https://bugzilla.kernel.org/show_bug.cgi?id=43247#c5
"If the OS has entered the suspend mode, the 1394 device can work after
the OS resume" with Fedora 16 kernel 3.3.y.

If I understand correctly, even suspend -> resume -> power off -> power on
-> plug in 1394 device gets it to work.

However,
https://bugs.launchpad.net/ubuntu/+source/linux/+bug/881688
"[Latitude XT3] Firewire nonfunctional after suspend" gives a more diffuse
picture:  All DMAs work correctly if the external 1394 node stood
connected during suspend, whereas plugging the external node in after
resume did not work with the originally tested Ubuntu 11.10 kernel 3.0 but
then magically worked with an Ubuntu 11.10 kernel 3.2.

This sounds all far too random to me.  Maybe the particular sequence how
the various functions of the O2Micro combo device are powered on and off
plays a role (1394 link & PHY + flash memory card reader).
-- 
Stefan Richter
-=====-===-- -=-= ===--
http://arcgraph.de/sr/



