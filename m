From: Matthias =?iso-8859-1?q?H=E4nel?= <matthias@php-site.de>
Subject: Re: raw1394 backlog (was Re: Sync with Linus, getting back to fluid development)
References: <20050710000704.GB2972@phunnypharm.org> <42D2BCE0.6080809@s5r6.in-berlin.de> <20050712110445.654c6178.unrau@papillon.ru>
In-Reply-To: <20050712110445.654c6178.unrau@papillon.ru>
MIME-Version: 1.0
Message-Id: <200507122113.34459.matthias@php-site.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 12 12:13:16 2005
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello,

Am Dienstag, 12. Juli 2005 07:04 schrieb Unrau Alexander:
> > I don't use raw1394 as a programmer and can't give qualified commments on
> > the problem report and proposed solution. Mathias, maybe you should
> > repost patch and explanation to have them discussed.
>
> I use raw1394 with ARM buffer and transfer to 2 ARM buffers video
> frames (~3Mb each) with async write transaction on speed ~20Mb/sec.
> On SMP kernel PC very fast deadlock.
Well, we did find the SMP lockup problem on either multi CPU systems and 
hyperthreading architectures. That means to me it is a general SMP problem 
witch is going to grow in future if dual-core systems come to market.  As far 
as I can see the problem is not SMP itself but the concurrency of some 
asynchronous events inside raw1394 when using ARM and FCP heavily. The patch 
works successfully for moths now in labor and production use. The Kconfig 
part is of course not pretty good. I did it to allow this patch to be tested 
separatly. If you like I could provide a patch that doesn't have the Kconfig 
option.
The second problem in async reception in raw1394 is that there is no breaking 
point where some obviously not needed packages aren't dropped. In this case 
you may lock up the entire kernel through a huge async-queue. Maybe we are 
alone with this problem since it just occours if you have heavy firewire load 
and if the CPU doesn't handle the packages fast enough (only asnyc mode). 
Actually, our normal throughput is approx. 42MByte/s (in a range from 
38MByte- 45MByte) in this case and only on some firewire boards and 
espacially in debug-mode it may occour.

As Stefan posts this link contains both patches:
http://marc.theaimsgroup.com/?l=linux1394-devel&m=111686572002047

with best regards
Matthias



