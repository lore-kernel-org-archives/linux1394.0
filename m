Date: Fri, 27 Jul 2012 21:00:04 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 1/3 v2 RFC] firewire: ohci: handle register access
	failure in SClk domain [Bug 43247]
Message-ID: <20120727210004.6113012a@stein>
In-Reply-To: <5012C0A9.7000506@canonical.com>
References: <20120527171402.4085250a@stein> <20120527171524.0592eb78@stein>
	<4FC25F00.3040409@ladisch.de> <20120528020632.48b4db20@stein>
	<20120528093900.21d5cfc5@stein> <20120528122131.0d7a6edc@stein>
	<5012C0A9.7000506@canonical.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ayan George <ayan.george@canonical.com>
Cc: linux1394-devel@lists.sourceforge.net, bugzilla-daemon@bugzilla.kernel.org, jennifer.li@o2micro.com

On Jul 27 Ayan George wrote:
> Hey Stefan,
> 
> I'm sorry I haven't been responsive when it comes to this bug.  I just
> wanted to let you know that the workaround one of the OEM team members
> came up with is to reload the driver after a drive is connected.

The workaround could be implemented in the kernel at the cost of
respectively many lines of code:  Wrap all of the controller initialization
into a self-rearming worqueue job.  The job attempts to initialize the
controller, checks for regAccessFail, if yes, shuts down the controller
and requeues itself for e.g. 5 seconds later.  Additional care must be
taken about .suspend(), .resume(), and module_exit().

However, this would be such a gross hack --- there must be something
simpler than that.  Perhaps serialization against initialization of the
SDHCI part would be the key, but so far it is unclear how that could be
systematically tested and (if successful) be properly implemented.

> I hope that information helps determine the root cause of the problem.

This finding would be consistent with the earlier finding that it also
works if a FireWire device is already connected when the laptop is powered
up IIRC.  On the other hand, Jennifer wrote in
https://bugzilla.kernel.org/show_bug.cgi?id=43247#c24:

| >  You might be able to try loading/unloading the modules in a loop to
| > reproduce the issue in a single boot.
| 
| We have tried to load/inload the firewire driver but it is unworkable.
| This is the test process: boot into Linux -> rmmod firewire -> insmod
| firewire -> firewire device still unworkable

So I guess this was tested without anything connected. 
-- 
Stefan Richter
-=====-===-- -=== ==-==
http://arcgraph.de/sr/



