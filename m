Message-ID: <430E16AA.4010601@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: the dreaded sbp2 abort message / file corruption
References: <20050823161247.A22493@server.foo>
In-Reply-To: <20050823161247.A22493@server.foo>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug 25 12:08:28 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Dan Maas wrote:
...
> Aug 22 01:17:18 render005 kernel: ieee1394: sbp2: aborting sbp2 command

One of the problems that make these hard to debug is that these messages 
may have a variety of reasons.

...
> I can't think
> of a way to verify the disk contents that doesn't involve a complete,
> uncached readback of all the data - which would be far too slow for my
> application. (it's already taking many hours to write the data, and
> doubling that time would be unacceptable).

The SBP-2 transport errors probably contribute to the slowness.

> At the moment I have fallen back to kernel 2.4.28-pre3 on an older
> Pentium 4 system, which seems not to cause corruption.

I still wonder whether Linux 2.4 behaves fundamentally different from 
2.6 in some way (thereby completely preventing one class of reasons for 
these command aborts) or whether Linux 2.4 is just a tiny bit luckier so 
that whatever condition causes the transport errors is much less likely 
to happen.

> Do you have any suggestions for how to start debugging this problem?

I certainly don't. Except maybe that you boot the 2.4.28-pre3 P4 into 
Linux 2.6 and try some SBP-2 transfers? (E.g. with a live Linux distro 
like Knoppix if the installed distro is not prepared for a 2.6 kernel.)

> The fact that the corruption is silent is much more worrying than its
> mere presence. I could pretty easily have my application re-write the
> affected data IF it could be notified of any errors by the write() or
> sync() system calls. However, it seems that the corruption occurs
> during lazy flushing of dirty filesystem buffers long AFTER my
> application has exited, so there is no way to pick up the error, other
> than checking the kernel log for "sbp2 abort" messages.

Could '-o sync' in the mount command line help? The sync manpage here 
says this option does not affect vfat but I don't trust the manpage 
entirely.

> (Judging from various mailing lists it sounds like there is some, er,
> turmoil in the SCSI<->SBP2 interaction in kernel 2.6.

If we look only on the _technical_ side of the sbp2<->scsi trouble, then 
it seems mostly related to hotplug issues, as far as I am aware of it. I 
doubt that reasons for transport failures should be looked for in the 
sbp2<->scsi interaction. But what do I know?

> Should I just wait until that is fixed?)

So far this strategy hardly payed off as far as sbp2 issues are 
concerned. :-)
-- 
Stefan Richter
-=====-=-=-= =--- ==--=
http://arcgraph.de/sr/



