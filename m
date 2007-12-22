Message-ID: <476C5C20.2080604@s5r6.in-berlin.de>
Date: Sat, 22 Dec 2007 01:36:48 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 9617] New: oops with macbook in target disk mode
	(firewire-ohci)
References: <bug-9617-4803@http.bugzilla.kernel.org/>
In-Reply-To: <bug-9617-4803@http.bugzilla.kernel.org/>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Please Cc: bugme-daemon@bugzilla.kernel.org in replies to this message.

For the list to know:

bugme-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=9617
> 
>            Summary: oops with macbook in target disk mode (firewire-ohci)
>            Product: Drivers
>            Version: 2.5
>      KernelVersion: 2.6.24-rc5-g2d0811f5-dirty
>           Platform: All
>         OS/Version: Linux
>               Tree: Mainline
>             Status: NEW
>           Severity: normal
>           Priority: P1
>          Component: IEEE1394
>         AssignedTo: drivers_ieee1394@kernel-bugs.osdl.org
>         ReportedBy: johannes@sipsolutions.net
> 
> 
> Most recent kernel where this bug did not occur: unknown
> Distribution: debian/unstable(+experimental)
> Hardware Environment: powerbook G4
> Software Environment: gnome?
> 
> kernel version is wireless-2.6#everything tree plus some local wireless patches
> 
> Problem Description:
> 
> System oopses as soon as I plug in a macbook in target-disk mode (with
> firewire-ohci).
> 
> Steps to reproduce:
> unload ohci1394, load firewire-ohci
> plug in cable connected to macbook in target-disk mode
> 
> Unlike with ohci1394, it oopses without mounting anything.

(The last sentence refers to
http://bugzilla.kernel.org/show_bug.cgi?id=9616 .)

> ------- Comment #1 from johannes@sipsolutions.net  2007-12-21 16:04 -------
> Created an attachment (id=14144)
>  --> (http://bugzilla.kernel.org/attachment.cgi?id=14144&action=view)
> image showing the oops
> 
> This one shows the oops with firewire-ohci, has the other stack's modules
> loaded but not ohci1394 so those aren't used.

-- 
Stefan Richter
-=====-=-=== ==-- =-==-
http://arcgraph.de/sr/



