Date: Sun, 17 Jul 2011 11:25:56 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Read phy registers in tasklet
Message-ID: <20110717112556.11020d30@stein>
In-Reply-To: <4E2294AC.4080902@gatzka.org>
References: <4DFF9E85.1070201@gatzka.org> <20110621100637.7e8b0017@stein>
	<4E005B0D.3080703@ladisch.de> <4E00E271.1030109@gatzka.org>
	<20110621225031.2533b3d9@stein> <4E022162.5020802@gatzka.org>
	<4E2294AC.4080902@gatzka.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan@gatzka.org
Cc: linux1394-devel@lists.sourceforge.net

On Jul 17 Stephan Gatzka wrote:
> Now I'm back from my vacation and want to start to move the bus reset 
> handler into a work queue. As a first step I suggest to use the default 
> work queue and not to instantiate a new one.

I think firewire-core's fw_workqueue is best, because it is non-reentrant
(like system_nrt_wq) and usable in memory reclaim paths (unlike any of
the current system workqueues).  The latter would be necessary for
firewire-sbp2 reconnects to work under memory pressure, which in turn means
firewire-core/-ohci need to run self-ID-complete handling in a memory
reclaim safe manner too.

> There is on question left: Is
> 
> git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394-2.6.git
> 
> the recommended repository to work with?

You can work on top of 2.6.39 (which doesn't have fw_workqueue though), or
3.0-rc7, or 3.0 when it is out, or on current linux1394-2.6.git 'master'.
The latter contains a few firewire-ohci changes that are meant to appear in
3.1-rc1.

This code is not changing fast.  Any rebasing to be done by me after you
submitted something for review and integration is likely going to be
trivial.
-- 
Stefan Richter
-=====-==-== -=== =---=
http://arcgraph.de/sr/



