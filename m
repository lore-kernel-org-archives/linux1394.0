Message-ID: <42C4D15F.1090702@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: Firewire not working in 2.6.12.2 kernel
References: <20050519132256.6b13244f.ryan.emge@securearchitecture.com>	 <1116523816.13884.80.camel@kino.dennedy.org>	 <20050519134807.0c837803.ryan.emge@securearchitecture.com>	 <1116525299.13884.87.camel@kino.dennedy.org>	 <20050519140536.3ec7276f.ryan.emge@securearchitecture.com>	 <1116526377.13884.104.camel@kino.dennedy.org>	 <20050630225406.7f9041e2.ryan.emge@securearchitecture.com>	 <1120188731.25002.295.camel@kino.dennedy.org>	 <20050701002521.1d8a0b3a.ryan.emge@securearchitecture.com> <1120191758.4847.11.camel@kino.dennedy.org>
In-Reply-To: <1120191758.4847.11.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 30 22:17:56 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: linux1394-user@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net

Dan Dennedy wrote:
> Until we figure out the cause and come up with a resolution, add
> "options ieee1394 disable_irm=1" to your /etc/modprobe.conf to make it
> automatic. I will ask you to test if and when we think we are onto
> something.

It's interesting to see that the IRM's bus resets not only disturb a few 
SBP-2 devices, but also an AV/C device (if I understood the discussion 
correctly).

These resets that disable_irm=1 suppresses are standardized procedures 
and I expect that Windows and OS X implement these as well, or at the 
very least the reset that ensures a cycle master capable root node. If 
these OSs implement the spec correctly, they also should always issue a 
reset after a device was added or removed. (They optimize the gap count, 
and a reset is supposed to follow each modification of the gap count.)

That is, IMO not the resets themselves are to be questioned, but perhaps 
their timing. Months ago (last year?) there was even one report that 
certain SBP-2 enclosures could only be detected by issuing another bus 
reset each time a bus reset was encountered. If I recall that case 
correctly, it was again a matter of the config ROM probe.

Two things to try:
  - Perform 1394a IRM functions earlier, i.e. immediately after nodemgr's
    host thread is woken up by a bus reset event, not after the small
    pause.
  - Or perform them later...

I've got to compare the spec and our implementation, but IEEE 1394 
defines a certain interval within which bus manager capable nodes are 
supposed to check out who becomes bus manager. An IRM that is not bus 
manager should perform no bus manager functions before that interval is 
past --- so he could determine whether there has one node become bus 
manager, against whom he should not compete. We are not compliant to 
IEEE 1394(a) yet in that department! (I don't say that Windows and OS X 
are fully compliant WRT determination of the bus manager.)

That said, the question remains whether a standards compliant timing is 
best or a timing that mimics Windows' and OS X's behaviour as closely as 
possible (whatever their timing actually is...).

Or maybe it is not really a timing problem. Maybe there are further 
refinements of nodemgr's ROM probe necessary, e.g. check for ack_tardy 
and retry later.
-- 
Stefan Richter
-=====-=-=-= -=== ----=
http://arcgraph.de/sr/



