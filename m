From: Ben Collins <bcollins@debian.org>
Subject: Re: raw1394 backlog (was Re: Sync with Linus, getting back to fluid development)
Message-ID: <20050712195401.GE27685@phunnypharm.org>
References: <20050710000704.GB2972@phunnypharm.org> <42D2BCE0.6080809@s5r6.in-berlin.de> <20050712110445.654c6178.unrau@papillon.ru> <200507122113.34459.matthias@php-site.de>
Mime-Version: 1.0
In-Reply-To: <200507122113.34459.matthias@php-site.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 12 12:55:56 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthias H?nel <matthias@php-site.de>
Cc: linux1394-devel@lists.sourceforge.net

I looked over your patch, and have a couple of concerns.

1) Are you running this patch with the DISABLE_SPINLOCKS part? I can't
accept disabling things like this. I'll need you to split out the
buffering part.

2) Please change your terminology to use "packets" and not "packages".
This isn't dpkg or rpm, it's ieee1394 :) We have packets.

3) I don't have my ieee1394 document handy, but what does it say about
this problem? There has to be some set way to handle overflow on the recv
end, so that the sender can accomodate. I suspect that since we've already
taken the packet in raw1394, and sent an ok ack back to the sender, it
assumed we are handling things correctly. There's no way to go back and
say "wait, we can't handle that packet".

I think what I am thinking is that raw1394 should not be buffering async
packets, but instead our host controller should be left to handle that.
raw1394 should not accept these packets until the user space program is
ready to use them. If userspace can't keep up with the async flow, then
buffering in the kernel is only a temporary hack, and just seems that it
will cause an avalanche like this no matter what. If we leave the packets
in the ieee1394 queue until they are accepted by raw1394, then we could
get proper error acks back to the sender when the packets don't get
handled (and our queue becomes much smaller and safer).

Is it possible to make raw1394 operate in this manner? Maybe I'm
misunderstanding what this patch does, and it in fact works similar to
this now.

On Tue, Jul 12, 2005 at 09:13:34PM +0200, Matthias H?nel wrote:
> Hello,
> 
> Am Dienstag, 12. Juli 2005 07:04 schrieb Unrau Alexander:
> > > I don't use raw1394 as a programmer and can't give qualified commments on
> > > the problem report and proposed solution. Mathias, maybe you should
> > > repost patch and explanation to have them discussed.
> >
> > I use raw1394 with ARM buffer and transfer to 2 ARM buffers video
> > frames (~3Mb each) with async write transaction on speed ~20Mb/sec.
> > On SMP kernel PC very fast deadlock.
> Well, we did find the SMP lockup problem on either multi CPU systems and 
> hyperthreading architectures. That means to me it is a general SMP problem 
> witch is going to grow in future if dual-core systems come to market.  As far 
> as I can see the problem is not SMP itself but the concurrency of some 
> asynchronous events inside raw1394 when using ARM and FCP heavily. The patch 
> works successfully for moths now in labor and production use. The Kconfig 
> part is of course not pretty good. I did it to allow this patch to be tested 
> separatly. If you like I could provide a patch that doesn't have the Kconfig 
> option.
> The second problem in async reception in raw1394 is that there is no breaking 
> point where some obviously not needed packages aren't dropped. In this case 
> you may lock up the entire kernel through a huge async-queue. Maybe we are 
> alone with this problem since it just occours if you have heavy firewire load 
> and if the CPU doesn't handle the packages fast enough (only asnyc mode). 
> Actually, our normal throughput is approx. 42MByte/s (in a range from 
> 38MByte- 45MByte) in this case and only on some firewire boards and 
> espacially in debug-mode it may occour.
> 
> As Stefan posts this link contains both patches:
> http://marc.theaimsgroup.com/?l=linux1394-devel&m=111686572002047
> 
> with best regards
> Matthias
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by the 'Do More With Dual!' webinar happening
> July 14 at 8am PDT/11am EDT. We invite you to explore the latest in dual
> core and dual graphics technology at this free one hour event hosted by HP,
> AMD, and NVIDIA.  To register visit http://www.hp.com/go/dualwebinar
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



