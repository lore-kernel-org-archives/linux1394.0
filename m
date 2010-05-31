Message-ID: <4C040121.2000304@s5r6.in-berlin.de>
Date: Mon, 31 May 2010 20:34:09 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 16085] New: video1394: can't unload after use
References: <bug-16085-4803@https.bugzilla.kernel.org/>
In-Reply-To: <bug-16085-4803@https.bugzilla.kernel.org/>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know.

bugzilla-daemon@bugzilla.kernel.org wrote:
> https://bugzilla.kernel.org/show_bug.cgi?id=16085
> 
>            Summary: video1394: can't unload after use
>            Product: Drivers
>            Version: 2.5
>     Kernel Version: 2.6.34
>           Platform: All
>         OS/Version: Linux
>               Tree: Mainline
>             Status: ASSIGNED
>           Severity: low
>           Priority: P1
>          Component: IEEE1394
>         AssignedTo: drivers_ieee1394@kernel-bugs.osdl.org
>         ReportedBy: stefanr@s5r6.in-berlin.de
>         Regression: No
> 
> 
> - load ohci1394 + raw1394 + video1394
>   - use it with Coriander and an IIDC camera
>   - shut video reception down in Coriander, exit
> 
> -> video1394 remains with module refcount 2 instead of 0 even though no openers
> of /dev/video1394/* exist anymore, can only be unloaded by "rmmod -f" (if
> kernel is configured to allow forced module unloading)
> 


bugzilla-daemon@bugzilla.kernel.org wrote:
> https://bugzilla.kernel.org/show_bug.cgi?id=16085
> 
> 
> Stefan Richter <stefanr@s5r6.in-berlin.de> changed:
> 
>            What    |Removed                     |Added
> ----------------------------------------------------------------------------
>              Status|ASSIGNED                    |RESOLVED
>              Blocks|                            |10046
>          Resolution|                            |WILL_NOT_FIX
> 
> 
> 
> 
> --- Comment #1 from Stefan Richter <stefanr@s5r6.in-berlin.de>  2010-05-31 18:31:30 ---
> video1394 is superseded by firewire-core -> won't fix

-- 
Stefan Richter
-=====-==-=- -=-= =====
http://arcgraph.de/sr/



