Message-ID: <4A675788.4050404@s5r6.in-berlin.de>
Date: Wed, 22 Jul 2009 20:16:40 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Fwd: [Bug 13808] New: "dv-grab" firewire camera causes kernel crashes
	in 64 bit kernels
References: <bug-13808-4803@http.bugzilla.kernel.org/>
In-Reply-To: <bug-13808-4803@http.bugzilla.kernel.org/>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know.

bugzilla-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=13808
> 
>            Summary: "dv-grab" firewire camera causes kernel crashes in 64
>                     bit kernels
>            Product: Drivers
>            Version: 2.5
>     Kernel Version: 2.6.29.5-191.fc11.x86_64 #1 SMP
>           Platform: All
>         OS/Version: Linux
>               Tree: Mainline
>             Status: NEW
>           Severity: high
>           Priority: P1
>          Component: IEEE1394
>         AssignedTo: drivers_ieee1394@kernel-bugs.osdl.org
>         ReportedBy: paul@cogito.org.uk
>         Regression: No
> 
> 
> I've had this problem a while, and the history is documented in Fedora bug
> 471708.  When I try to download digital video from my DV camera using FireWire
> I get dropped data.  Not long after I get kernel oops or my computer locks up
> (its normally very stable).
> 
> I'm running Fedora 64 bit on a quad Core 2 machine.  However another machine
> running 32 bit Ubuntu (dual P4) works fine.  Both machines are using the same
> TSB43AB23 chip, so I suspect the problem is in the 64 bit compilation of the
> driver for that chip.  Hence I'm posting the bug report here.
> 

I have asked the reporter for a kernel panic message at the bugzilla, 
and whether he uses ohci1394 or firewire-ohci on the Ubuntu box.
-- 
Stefan Richter
-=====-==--= -=== =-==-
http://arcgraph.de/sr/



