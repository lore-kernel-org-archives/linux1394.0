From: Gene Heskett <gene.heskett@gmail.com>
Subject: Re: firewire question, kernel-2.6.38.4
Date: Fri, 29 Apr 2011 20:18:27 -0400
References: <201104281025.37767.gene.heskett@gmail.com>
	<20110429201852.66ffa555@stein> <20110430003050.31009be3@stein>
In-Reply-To: <20110430003050.31009be3@stein>
MIME-Version: 1.0
Message-Id: <201104292018.27732.gene.heskett@gmail.com>
Content-Type: Text/Plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Friday, April 29, 2011 08:14:39 PM Stefan Richter did opine:

> On Apr 29 Stefan Richter wrote:
> > On Apr 29 Clemens Ladisch wrote:
> > > Stefan, I don't quite understand this asynchronous device lifetime
> > > stuff, but might it be possible that some work from the previous
> > > duplicated or aborted bus reset was still queued, gets executed
> > > afterwards (or in parallel?), and fails its read transactions due
> > > to a now wrong generation value?
> > 
> > This should not happen.  But this log message with its timestamp and
> > context lets me suspect that we have a bug in this regard.  When the
> > workqueue infrastructure was changed, I did review whether
> > core-device.c's assumptions would break.  Maybe missed something.
> 
> Uh oh, I forgot that firewire-core is yet to be switched from system_wq
> to a non-reentrant workqueue.  (Actually to a WQ_NON_REENTRANT |
> WQ_MEM_RECLAIM workqueue for firewire-sbp2's sake.)  I hid the patch in
> plain sight.
> http://git.kernel.org/?p=linux/kernel/git/ieee1394/linux1394-2.6.git;a=s
> hortlog;h=refs/heads/workqueue
> http://thread.gmane.org/gmane.linux.kernel/1046799/focus=1047720
> 
> I don't know though if parallel execution of device work was indeed
> going on in Gene's log.

In any event, I suspect, since that doesn't seem to be where the errors are 
being generated in this instant case, I likely am dead in the water until 
all the stuff I have now gets switched to the later libraw1394 at >=2.0.

Many thanks for the attempted enlightenment everybody.

-- 
Cheers, Gene
"There are four boxes to be used in defense of liberty:
 soap, ballot, jury, and ammo. Please use in that order."
-Ed Howdershelt (Author)
<http://tinyurl.com/ddg5bz>
<http://www.cantrip.org/gatto.html>
What makes the universe so hard to comprehend is that there's nothing
to compare it with.



