Date: Mon, 17 Jan 2011 21:53:23 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [Bug 26902] Firewire/V4L Losing Nodes
Message-ID: <20110117215323.4d6d8c52@stein>
In-Reply-To: <201101171343.p0HDhN14005126@demeter1.kernel.org>
References: <bug-26902-4803@https.bugzilla.kernel.org/>
	<201101171343.p0HDhN14005126@demeter1.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bugzilla-daemon@bugzilla.kernel.org
Cc: linux1394-devel@lists.sourceforge.net

> The firewire card is PCI, but not sure of make/model separate from the lspci
> output.  It uses the motherboard's/PC's power.  The firewire is device is a
> cable box: Scientific Atlanta 4240 HDC.

The 12V power rail of PCI slots is too weak to use it as FireWire bus power
source.  However, the Scientific Atlanta 4240 HDC is apparently
self-powered and should thus not be affected by insufficient FireWire bus
power.  So, the PCI bus just needs to power the FireWire controller card
itself which should be well within the power budget.

But maybe your graphics card draws more power with recent drivers
(perhaps decoding tasks that were previously performed by the CPU are now
offloaded onto the GPU) and stresses the mainboard's power rails even more
than PCI devices like your NEC controller can tolerate.

I forgot:  /sys/bus/firewire/devices/fw1/config_rom would be good to see.
(It's a binary file, just attach it as-is.)
-- 
Stefan Richter
-=====-==-== ---= =---=
http://arcgraph.de/sr/



