Message-ID: <488D65C3.6090105@s5r6.in-berlin.de>
Date: Mon, 28 Jul 2008 08:22:59 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 1394 not initialized on Gentoo
References: <b1d8b0a70807270032r61611509sea89d5bbe80859dc@mail.gmail.com>	
	<488C4053.6020402@s5r6.in-berlin.de>
	<b1d8b0a70807272058u5b111e91ud84035f93aefdef@mail.gmail.com>
In-Reply-To: <b1d8b0a70807272058u5b111e91ud84035f93aefdef@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel Jircik <djircik@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

Daniel Jircik wrote:
> I tried 3 different cards all 6306 based with same results. These all came
> out of old 32 bit machines. I'll go pickup a more up to date card tommorow.
> What is the current chipset I should be looking for or recomended vendor.

In that case there _may_ be a problem between the cards and the 
motherboard's PCI subsystem.  A driver bug cannot be ruled out yet 
either, but since driver initialization happens serially and the bug 
occurs early in initialization, I don't see how there would be a 
significant difference from the driver's POV between the older PCs and 
the MSI K9A2 CF (790X, Phenom) based one.

You should still quickly try the new firewire-ohci driver.  It would be 
interesting to know whether it successfully creates devices (in 
/sys/bus/firewire/devices) for the card and for the camera, what GUIDs 
are reported by firewire-core in dmesg, and whether this happens with a 
moderate number of interrupts (instead of either almost none or 
extremely many as with ohci1394, in /proc/interrupts).

You should also look into the BIOS settings if there is anything 
significant which affects the PCI slots.  Also try to dig up the data 
sheets of the FireWire cards to make sure that they are compatible with 
the PCI slots of the motherboard in the first place.  (According to 
MSI's K9A2 CF spec: 32bit 3.3V/5V, according to AMD's ATI SB600 spec: 
PCI rev 2.3 33MHz; so any 32bit PCI card should work, but what do I know 
about PCI...).

If you want to try other cards, then try one with a different chip from 
VT6306.  Newly manufactured cards are still often based on VT6306, hence 
your choice boils down to cards for which the vendor explicitly 
specifies a chipset other than VIA, or a 1394b card (VIA does not 
manufacture 1394b controllers), or a PCI Express card (I never heard of 
a PCIe FireWire card with a VIA controller on it; AFAIK PCIe FireWire 
cards are based on Texas Instruments or Agere chips).
-- 
Stefan Richter
-=====-==--- -=== ===--
http://arcgraph.de/sr/



