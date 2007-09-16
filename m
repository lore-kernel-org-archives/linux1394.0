Subject: Re: [1/3] 2.6.23-rc6: known regressions v2 --- ieee1394, empty
	suspend stopped working
From: Thomas Gleixner <tglx@linutronix.de>
In-Reply-To: <20070916024159.c067dc1a.akpm@linux-foundation.org>
References: <46EB436E.6030509@googlemail.com>
	<46ECF8C8.5040308@s5r6.in-berlin.de>
	<20070916024159.c067dc1a.akpm@linux-foundation.org>
Date: Sun, 16 Sep 2007 15:25:24 +0200
Message-Id: <1189949124.4319.13.camel@chaos>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Gabriel C <nix.or.die@googlemail.com>, Michal Piotrowski <michal.k.k.piotrowski@gmail.com>, Ben Collins <ben.collins@ubuntu.com>, LKML <linux-kernel@vger.kernel.org>, Stefan Richter <stefanr@s5r6.in-berlin.de>, Pavel Machek <pavel@ucw.cz>, linux1394-devel@lists.sourceforge.net, Linus Torvalds <torvalds@linux-foundation.org>

On Sun, 2007-09-16 at 02:41 -0700, Andrew Morton wrote:
> > I did a quick test on my main test machine, a Mac mini running x86-64
> > Linux.  Regardless whether swap is on or off and whether ieee1394 and
> > ohci1394 are loaded or not, it always behaves the same.  It does
> > something, then ends up with power LED off but a non-blinking cursor,
> > i.e. _, still shown on the text console.  Is this good or bad?  Note, I
> > didn't try to resume and won't, because I'm out of spare time.
> 
> When it is in this state, try hitting a key lots of times.  It Works For Me ;)
> 
> Try Thomas's hrt tree, below.  It Also Works For Me.

Will not help much. He is running x86-64 which is not affected by
clockevents & Co. (yet).

	tglx





