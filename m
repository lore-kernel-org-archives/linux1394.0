Date: Fri, 21 Aug 2009 20:15:46 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Fwd: [Bug 14029] OOPS: hrtimer_interrupt (raw DV device (DV camera)
	kills the machine)
In-Reply-To: <200908202255.n7KMtIlP020534@demeter.kernel.org>
Message-ID: <tkrat.17a85148eab683c5@s5r6.in-berlin.de>
References: <bug-14029-4803@http.bugzilla.kernel.org/>
	<200908202255.n7KMtIlP020534@demeter.kernel.org>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know.

bugzilla-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=14029
> 
> 
> Andrew Morton <akpm@linux-foundation.org> changed:
> 
>            What    |Removed                     |Added
> ----------------------------------------------------------------------------
>                  CC|                            |akpm@linux-foundation.org
>           Component|Other                       |IEEE1394
>          AssignedTo|other_other@kernel-bugs.osd |drivers_ieee1394@kernel-bug
>                    |l.org                       |s.osdl.org
>             Product|Other                       |Drivers
> 
> 
> 
> 
> --- Comment #6 from Andrew Morton <akpm@linux-foundation.org>  2009-08-20 22:55:17 ---
> Stefan, couild you please take a peek at this one?
> 
> It's a stack overrun so it's hard to tell what caused it.  DV capture
> is implicated though.
> 
> Martin, if you have CONFIG_4KSTACKS enabled then you could disable that.
> This may well "fix" the problem.  We can then use CONFIG_DEBUG_STACKOVERFLOW
> and CONFIG_DEBUG_STACK_USAGE to work out where things are going wrong.
> 
> Or there might be support for debugging stack usage problems in the new tracer
> code - we can ask Steven Rostedt and co to help out if so.
> 
> Thanks.

Opening comment in the bug:

>>>
I want to capture some DV data via firewire 1394a. Kernels 2.6.30.4 and 2.6.31-
are both affected. I will attach the stacktraces. I haven't been resolving a
linux kernel OOPS for a while so to ensure you I will also attach what I did,
showing that the bzImage I booted off is relevant to the vmlinux file.

The crashes had slighly different behavior. The one with 2.6.30.4 forced the
machine to reboot. The one with 2.6.31-rc5-git7 just locked up the machine. No
SysRq magic keys working. This is highly reproducible.
<<<

Two crash logs:
http://bugzilla.kernel.org/attachment.cgi?id=22795
http://bugzilla.kernel.org/attachment.cgi?id=22796
-- 
Stefan Richter
-=====-==--= =--- =-=-=
http://arcgraph.de/sr/




