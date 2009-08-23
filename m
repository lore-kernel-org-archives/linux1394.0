Message-ID: <4A912AD5.2030200@s5r6.in-berlin.de>
Date: Sun, 23 Aug 2009 13:41:09 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Fwd: [Bug 14029] OOPS: hrtimer_interrupt (raw DV device (DV
	camera) kills the machine)
References: <bug-14029-4803@http.bugzilla.kernel.org/>
	<200908202255.n7KMtIlP020534@demeter.kernel.org>
	<tkrat.17a85148eab683c5@s5r6.in-berlin.de>
In-Reply-To: <tkrat.17a85148eab683c5@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> For the list to know.
> 
> bugzilla-daemon@bugzilla.kernel.org wrote:
>> http://bugzilla.kernel.org/show_bug.cgi?id=14029
[...]
> Opening comment in the bug:
> >>>
> I want to capture some DV data via firewire 1394a. Kernels 2.6.30.4 and 2.6.31-
> are both affected. I will attach the stacktraces. I haven't been resolving a
> linux kernel OOPS for a while so to ensure you I will also attach what I did,
> showing that the bzImage I booted off is relevant to the vmlinux file.
> 
> The crashes had slighly different behavior. The one with 2.6.30.4 forced the
> machine to reboot. The one with 2.6.31-rc5-git7 just locked up the machine. No
> SysRq magic keys working. This is highly reproducible.
> <<<

This happened with the old 1394 driver stack.  But the reporter observed 
these panics also with the new stack now.  Hence it is IMO very unlikely 
that the bug is caused by the 1394 drivers, even though it is triggered 
by DV capture.
-- 
Stefan Richter
-=====-==--= =--- =-===
http://arcgraph.de/sr/



