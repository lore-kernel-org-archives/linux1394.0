Subject: Arrggghhh!
From: tal <tal@vextech.net>
Message-Id: <1056675655.729.26.camel@lappy2.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 26 18:05:13 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Once upon a time, my system was lovely. It just worked and was called
Debian Sid. Unfortunately Mr and Mrs Gremlin have decided to pay me a
visit. No matter how nicely I ask them to go away, they refuse to bugger
off.

Two weeks ago I had no problems capturing from a camera, and using a dvd
burner. Not now though. E.g. Kino tells me there's no camera attached,
or it's powered off. Going back to basics with gscanbus I get:

$ gscanbus
Error while reading from IEEE1394: : Resource temporarily unavailable
something is wrong here
Error while reading from IEEE1394: : Resource temporarily unavailable
Could not read topologyMap
Error while reading from IEEE1394: : Resource temporarily unavailable
Could not read topologyMap
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable 


Reading the archives implies I should be using a later kernel. Well, I
was on 2.4.21 with the preempt patch. In desperation I've resorted to a
vanilla 2.4.21. Same results. I've also tried a few -pre and -rc patches
on 2.4.20. Still no joy.

My .config:
#
# IEEE 1394 (FireWire) support (EXPERIMENTAL)
#
CONFIG_IEEE1394=m
# CONFIG_IEEE1394_PCILYNX is not set
CONFIG_IEEE1394_OHCI1394=m
CONFIG_IEEE1394_VIDEO1394=m
CONFIG_IEEE1394_SBP2=m
# CONFIG_IEEE1394_SBP2_PHYS_DMA is not set
# CONFIG_IEEE1394_ETH1394 is not set
# CONFIG_IEEE1394_DV1394 is not set
CONFIG_IEEE1394_RAWIO=m
# CONFIG_IEEE1394_CMP is not set
# CONFIG_IEEE1394_VERBOSEDEBUG is not set


Configuring IEEE1394_VERBOSEDEBUG resulted in around 200,000 messages
like this:

Jun 26 20:23:06 lappy2 kernel: ohci1394_0: Single packet rcv'd
Jun 26 20:23:06 lappy2 kernel: ohci1394_0: IntEvent: 00000010
Jun 26 20:23:06 lappy2 kernel: ohci1394_0: Got RQPkt interrupt
status=0x00009409


If I launch gscanbus with nothing plugged in or powered on, the window
pops up with the Tux icon and "S400 Linux OHCI-1394" text below it. The
very atto-second I switch on a device, the "Error while reading from
IEEE1394: : Resource temporarily unavailable" message starts to scroll
up the xterm. Switch the device off, and the messages stop.

I've tried resetting the bus from gscanbus to no avail.

I'm not sure whether I've updated something via `apt-get upgrade` and
that's broken 1394, or something else is screwed and I can't find it.

dmesg is pretty quiet with the 1394 messages limited to:

raw1394: /dev/raw1394 device initialized
ohci1394: $Rev: 896 $ Ben Collins <bcollins@debian.org>
PCI: Found IRQ 11 for device 02:04.0
PCI: Sharing IRQ 11 with 02:0a.0
ohci1394_0: OHCI-1394 1.1 (PCI): IRQ=[11]  MMIO=[e8204000-e82047ff]  Max
Packet=[2048]
ieee1394: Host added: Node[00:1023]  GUID[00000000001e08f4]  [Linux
OHCI-1394]


Am I correct in assuming the stock 2.4.21 kernel is fine to use with
1394, or should it be patched like ye olde worlde ones? I'm sure I never
had to patch the 2.4.21-pre/rc before.

I'm also wondering whether the 1394 device on the laptop has died. 

Any ideas anyone?

Regards,
Tony



