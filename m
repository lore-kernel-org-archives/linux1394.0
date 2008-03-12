Message-ID: <47D7DCB9.9050002@s5r6.in-berlin.de>
Date: Wed, 12 Mar 2008 14:38:01 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [libdc] EINTR and DC1394_CAPTURE_POLICY_WAIT
References: <47D58576.403@astraw.com>	<1205177068.12829.15.camel@aries.csail.mit.edu>	<1205286525.5922.10.camel@spiff>	<1205287774.12500.2.camel@pisces.mit.edu>
	<1205290554.5922.73.camel@spiff>
In-Reply-To: <1205290554.5922.73.camel@spiff>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: libdc1394-devel@lists.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net

(adding Cc: linux1394-devel)

Damien Douxchamps wrote at libdc1394-devel:
> On Tue, 2008-03-11 at 22:09 -0400, David Moore wrote:
>> By the way, glibc normally handles these restarts automatically, and
>> ioctl() should rarely return EINTR.  The problem here is that the
>> video1394 driver is returning EINTR directly (bad) when it should be
>> returning ERESTARTSYS (with which glibc does the right thing).  Oh well,
>> that driver will be removed from the kernel at some point anyway.
> 
> It'd be nice to patch video1394 for two reasons: to "do the right
> thing" (tm) and also to bump the date of the last update of the driver.
> You know, just so people think it's maintained ;)

The existence of the new drivers (currently "alternative experimental"
drivers, at some point in the future replacement drivers) only means for
the maintenance of the "classic" linux1394 drivers:

  - Some of our workforce is diverted towards the new drivers.

  - We should avoid any disruptive changes to the linux1394 drivers.
    Fixes which require disruptive changes should consist of "do it
    in the new drivers instead".

We need to avoid regressions in the linux1394 drivers, but we have too
few resources to do the necessary tests to prevent regressions by
disruptive changes.

I have a brief collection of bugs in the linux1394 drivers which I won't
be fixing and which I don't see anyone else going to fix:
http://bugzilla.kernel.org/show_bug.cgi?id=10046
The rejected/will_not_fix status of these bugzilla entries
notwithstanding, if anybody is interested in fixing them and is able to
submit patches or otherwise support us in getting them fixed --- and if
they can be fixed with low risk of regressions --- then the fixes should
go in.

So, if you guys think that

 	if (signal_pending(current))
-		return -EINTR;
+		return -ERESTARTSYS;

in video1394 is non-intrusive enough, then we should do it.  And if you
think that this fix is really safe and required, then you/we/I can
submit it to the few currently maintained "-stable" kernel branches as
well, so that distributors pick it up soon.
-- 
Stefan Richter
-=====-==--- --== -==--
http://arcgraph.de/sr/



