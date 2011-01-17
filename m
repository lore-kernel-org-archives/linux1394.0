Date: Mon, 17 Jan 2011 08:47:29 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [Bug 26902] New: Firewire/V4L Losing Nodes
Message-ID: <20110117084729.4c00ea72@stein>
In-Reply-To: <bug-26902-4803@https.bugzilla.kernel.org/>
References: <bug-26902-4803@https.bugzilla.kernel.org/>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know.

On Jan 17 bugzilla-daemon@bugzilla.kernel.org wrote:
> https://bugzilla.kernel.org/show_bug.cgi?id=26902
> 
>            Summary: Firewire/V4L Losing Nodes
>            Product: Drivers
>            Version: 2.5
>     Kernel Version: 2.6.37
>           Platform: All
>         OS/Version: Linux
>               Tree: Mainline
>             Status: NEW
>           Severity: normal
>           Priority: P1
>          Component: IEEE1394
>         AssignedTo: drivers_ieee1394@kernel-bugs.osdl.org
>         ReportedBy: bmlong137@gmail.com
>         Regression: No
> 
> 
> System:
> I am experiencing the same problem with both the 2.6.35 and 2.6.37 kernels.  In
> 2.6.35, I used the old-style *1394 module and in 2.6.37, I used the new-style
> firewore_*.  In either case, the same issue occurs.  The only exception is when
> I use the 2.6.35 kernel without V4L backports.  So this is seemingly related to
> V4L too.
> 
> Issue:
> Firewire works as expected, except in one situation.  When I start watching
> video (HDMI/radeon), 'plugreport' shows empty nodes within 5 seconds.  The
> nodes stay empty until I finish watching video.
> 
> The following lines show up in 'dmesg' when I start watching video:
> ... (the first 2 lines repeat many times)
> [35465.384092] firewire_ohci: isochronous cycle inconsistent
> [35465.385084] firewire_ohci: isochronous cycle inconsistent
> [35467.350038] firewire_core: BM lock failed, making local node (ffc0) root.
> [35467.350044] firewire_core: phy config: card 2, new root=ffc0, gap_count=5
> [35467.370270] firewire_core: skipped bus generations, destroying all nodes
> [35467.560045] firewire_core: giving up on refresh of device fw1
> [35467.870131] firewire_core: rediscovered device fw0
> 
> The following lines show up in 'dmesg' when I finish watching video:
> ... (the first 2 lines repeat many times)
> [35470.404587] firewire_ohci: isochronous cycle inconsistent
> [35470.419459] firewire_ohci: isochronous cycle inconsistent
> [35471.021023] firewire_core: rediscovered device fw1
> 
> I do not have this problem when I watch Flash-based videos or when I listen to
> music over the same HDMI connection.  It happens when I watch either HD or SD
> recordings.
> 
> I use V4L for the hdpvr, ivtv, cx8800, and related modules.  Here are the
> applicable interrupts:
>  16:        129      16061   IO-APIC-fasteoi   ohci_hcd:usb3, ohci_hcd:usb4,
> hda_intel
>  17:      37909    3471965   IO-APIC-fasteoi   ehci_hcd:usb1, firewire_ohci
>  18:      26680    3791928   IO-APIC-fasteoi   ohci_hcd:usb5, ohci_hcd:usb6,
> ohci_hcd:usb7, radeon
>  19:      17244    1348492   IO-APIC-fasteoi   ehci_hcd:usb2, hda_intel
>  20:      70886    9073825   IO-APIC-fasteoi   ivtv0
>  21:      10652     816780   IO-APIC-fasteoi   0000:05:06.0
>  22:      44176    3649840   IO-APIC-fasteoi   cx88[0], cx88[0], cx88[0]
> 
> Thanks,
> Brian
> 



-- 
Stefan Richter
-=====-==-== ---= =---=
http://arcgraph.de/sr/



