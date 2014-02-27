From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 43247] O2 micro SD/MMC+1394 controller: 1394 device can't work
	(Register access failure)
Date: Thu, 27 Feb 2014 17:45:26 +0000
Message-ID: <bug-43247-52301-FMcUe5c6A7@https.bugzilla.kernel.org/>
In-Reply-To: <bug-43247-52301@https.bugzilla.kernel.org/>
References: <bug-43247-52301@https.bugzilla.kernel.org/>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

https://bugzilla.kernel.org/show_bug.cgi?id=43247

--- Comment #31 from Peter Hurley <peter@hurleysoftware.com> ---
(In reply to Bjorn Helgaas from comment #23)
> > Jennifer and the other reporters of the issue most certainly all used
> > modular kernels, i.e. got the drivers loaded by udev.
> >
> > module_init() doesn't matter, but
> >   - .probe(),
> >   - .resume()
> > do.  So as you say, if the drivers were statically linked, then at least
> > .probe() would be performed serially, one PCI device after another,
> > right?  But AFAIK .resume() would still be performed in parallel by a
> > pool of kernel threads in current kernels.
> 
> OK, I see.  When both drivers are loaded near the same time via udev,
> the firewire driver doesn't work correctly.  I don't know of anything
> that serializes driver registration from dynamically loaded modules.

I think there is a way to serialize these probes:

1. load the pci-stub driver early to claim one of the PCI ids, eg. the firewire
id 1217:13f7
2. create a udev rule that matches the other PCI id, eg. the SD host controller
id 1217:8321, but runs a script that unbinds pci-stub and modprobes
firewire-ohci

This may even be possible without pci-stub, and only using udev rules by
matching the pci MODALIAS for one of the pci functions but doing nothing, like:

ACTION=="add", SUBSYSTEM=="pci", ENV{MODALIAS}=="pci:v000011C1d00005811*",
RUN:=""

and then doing step 2 above (maybe in the same udev rules file):

ACTION=="add", DRIVER="sdhci", ATTR{idVendor}=="1217", ATTR{idProduct}=="8321",
RUN+="/sbin/modprobe firewire-ohci"

This won't work for a built-in firewire-ohci but that's not very common,
and this doesn't fix resume.

-- 
You are receiving this mail because:
You are on the CC list for the bug.
You are watching the assignee of the bug.



