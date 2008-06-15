Message-ID: <485584EC.5080906@s5r6.in-berlin.de>
Date: Sun, 15 Jun 2008 23:09:00 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: [Bug 10922] New: firewire: kernel locks up after bus generation
	roll-over
References: <bug-10922-4803@http.bugzilla.kernel.org/>
In-Reply-To: <bug-10922-4803@http.bugzilla.kernel.org/>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know.

bugme-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=10922
> 
>            Summary: firewire: kernel locks up after bus generation roll-over
>            Product: Drivers
>            Version: 2.5
>      KernelVersion: all
>           Platform: All
>         OS/Version: Linux
>               Tree: Mainline
>             Status: NEW
>           Severity: normal
>           Priority: P1
>          Component: IEEE1394
>         AssignedTo: drivers_ieee1394@kernel-bugs.osdl.org
>         ReportedBy: stefan-r-bz@s5r6.in-berlin.de
> 
> 
> Steps to reproduce:
> Trigger bus resets with firecontrol or any other way.
> After the bus generation went from 255 to 0 or from 0 to 1, the machine freezes.
> This has been observed with different controllers.
> 
> 
> ------- Comment #1 from stefan-r-bz@s5r6.in-berlin.de  2008-06-15 13:51 -------
> Created an attachment (id=16494)
>  --> (http://bugzilla.kernel.org/attachment.cgi?id=16494&action=view)
> screenshot of last kernel messages
> 
> 
> ------- Comment #2 from stefan-r-bz@s5r6.in-berlin.de  2008-06-15 14:05 -------
> As seen in the screenshot, the bug does not neccesarily happen directly at
> generation 0.  Here it happened at generation 1.
> 
> In generation 255:
>     1394commander forces a bus reset.
> Generation counter increments from 255 to 0.
> Synthesized PHY packet is recorded, selfIDs are logged.
> In generation 0:
>     fw-core sends a phy config packet to get the gap count down.
>     fw-core forces a bus reset.
> Generation counter increments from 0 to 1.
> Synthesized PHY packet is recorded, selfIDs are logged.
> Kernel locks up.

-- 
Stefan Richter
-=====-==--- -==- -====
http://arcgraph.de/sr/



