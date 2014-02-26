From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 43247] O2 micro SD/MMC+1394 controller: 1394 device can't work
	(Register access failure)
Date: Wed, 26 Feb 2014 22:52:46 +0000
Message-ID: <bug-43247-52301-XTuIofnf2N@https.bugzilla.kernel.org/>
In-Reply-To: <bug-43247-52301@https.bugzilla.kernel.org/>
References: <bug-43247-52301@https.bugzilla.kernel.org/>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

https://bugzilla.kernel.org/show_bug.cgi?id=43247

Peter Hurley <peter@hurleysoftware.com> changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
                 CC|                            |peter@hurleysoftware.com

--- Comment #30 from Peter Hurley <peter@hurleysoftware.com> ---
(In reply to Bjorn Helgaas from comment #23)
> > From what I can tell, there is no driver bug but an unfortunate interaction
> > between parts of a combo controller which in theory should functionally be
> > totally unrelated.
> 
> That's plausible.  But I can't think of anything useful the PCI core
> can do here.  If you can identify a hardware issue in the device, it's
> possible you could write a quirk to work around it.  But after the
> driver has called pci_enable_device() (the last point at which quirks
> are applied), the PCI core is pretty much out of the picture.
> 
> Maybe something could be added to one or both drivers to look for
> these devices and try deal with them?  I'm afraid I don't have any
> good ideas here.

I think this may be a hardware bug with concurrent PCI Configuration
transactions to different functions of the O2 multi-function device.

Either the PCI-to-PCI bridge is conflating different transactions to different
functions on the same device or the device is.

When sdhci and firewire-ohci are probing simultaneously, the sdhci driver gets
a bad BAR size (in addition to the firewire-ohci error):

sdhci: Secure Digital Host Controller Interface driver
sdhci: Copyright(c) Pierre Ossman
firewire_ohci: Register access failure - please notify
linux1394-dev@lists.sf.net
firewire_ohci: Added fw-ohci device 0000:09:00.0, OHCI v1.10, 8 IR + 8 IT
contexts, quirks 0x10
sdhci-pci 0000:09:00.1: SDHCI controller found [1217:8321] (rev 5)
sdhci-pci 0000:09:00.1: Invalid iomem size. You may experience problems.
mmc0: SDHCI controller on PCI [0000:09:00.1] using DMA

Would anyone with this hardware be willing to run an instrumentation patch I
could supply?

-- 
You are receiving this mail because:
You are on the CC list for the bug.
You are watching the assignee of the bug.



