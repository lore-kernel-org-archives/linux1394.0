Message-ID: <41CD5915.7020105@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: A solution for bus resets
References: <20041213.082657.112626482.ppercot@free.fr>	<1103902547.3839.16.camel@kino.dennedy.org> <20041225.010404.130242971.ppercot@free.fr>
In-Reply-To: <20041225.010404.130242971.ppercot@free.fr>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Dec 25 04:12:00 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Patrick Percot <ppercot@free.fr>

Patrick Percot wrote:
> I moved my code back to nodemgr.c,

Where did you move it, nodemgr_host_thread, *_irm_duties, one of the 
functions for device probing, or nodemgr_host_reset? I think it would be 
good to concentrate all timing related code in nodemgr_host_thread.
(Of course there are also some other timeouts and delays in sbp2.)

> HZ/20 does not work for my hardware. HZ/10 works fine.

That would be
  - nodemgr's original 252ms,
  - your additional 100ms,
  - then nodemgr scans the bus, binds sbp2 to a device, sbp2 also scans
    the device's config ROM,
  - then sbp2 waits for 1000ms (only on 1st login, not on a reconnect),
  - then logs in, adds it to scsi, scsi scans it with an inquiry command.

> But, there is a bad news. It  does not work under 2.6.9 kernel, it works
> only under 2.4.28. Do you have an idea ?

Does it still fail the same way as you described in November in "Problem 
loading SCSI Host", i.e. misses to detect SBP-2 capability without error 
message? Or are there new failure symptoms?

> I am using a 2.4.28 kernel, because processes launched under Emacs (Java
> compiler,  LaTeX processor,  ...)  are  approximatively 10  or  20 times
> slower and are much more CPU greedy under 2.6.9 than under 2.4.28, and I
> have not discovered the reason (I have not searched yet :).

Hmm, no idea. Maybe it is related to task scheduler/ preemption/ IO 
scheduler/ network scheduler/ missing DRI/ power management...
-- 
Stefan Richter
-=====-=-=-- ==-- ==--=
http://arcgraph.de/sr/



