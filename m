Date: Sat, 30 Apr 2011 00:30:50 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: firewire question, kernel-2.6.38.4
Message-ID: <20110430003050.31009be3@stein>
In-Reply-To: <20110429201852.66ffa555@stein>
References: <201104281025.37767.gene.heskett@gmail.com>
	<4DBA61E6.6030206@ladisch.de>
	<201104290718.44117.gene.heskett@gmail.com>
	<4DBAB03C.5050002@ladisch.de> <20110429201852.66ffa555@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Gene Heskett <gene.heskett@gmail.com>, linux1394-devel@lists.sourceforge.net

On Apr 29 Stefan Richter wrote:
> On Apr 29 Clemens Ladisch wrote:
> > Stefan, I don't quite understand this asynchronous device lifetime stuff,
> > but might it be possible that some work from the previous duplicated or
> > aborted bus reset was still queued, gets executed afterwards (or in
> > parallel?), and fails its read transactions due to a now wrong
> > generation value?
> 
> This should not happen.  But this log message with its timestamp and
> context lets me suspect that we have a bug in this regard.  When the
> workqueue infrastructure was changed, I did review whether core-device.c's
> assumptions would break.  Maybe missed something.

Uh oh, I forgot that firewire-core is yet to be switched from system_wq to
a non-reentrant workqueue.  (Actually to a WQ_NON_REENTRANT |
WQ_MEM_RECLAIM workqueue for firewire-sbp2's sake.)  I hid the patch in
plain sight.
http://git.kernel.org/?p=linux/kernel/git/ieee1394/linux1394-2.6.git;a=shortlog;h=refs/heads/workqueue
http://thread.gmane.org/gmane.linux.kernel/1046799/focus=1047720

I don't know though if parallel execution of device work was indeed going
on in Gene's log.
-- 
Stefan Richter
-=====-==-== -=-- ====-
http://arcgraph.de/sr/



