Date: Fri, 17 Nov 2006 08:16:50 +0100
From: Mattia Dongili <malattia@linux.it>
Subject: Re: 2.6.19-rc5-mm2
Message-ID: <20061117071650.GA4974@inferi.kami.home>
References: <20061114014125.dd315fff.akpm@osdl.org>
	<20061116171715.GA3645@inferi.kami.home>
	<455CAE0F.1080502@s5r6.in-berlin.de>
	<20061116203926.GA3314@inferi.kami.home>
	<455CEB48.5000906@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <455CEB48.5000906@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net, bcollins@debian.org, linux-kernel@vger.kernel.org

On Thu, Nov 16, 2006 at 11:50:48PM +0100, Stefan Richter wrote:
> Mattia Dongili wrote:
> > On Thu, Nov 16, 2006 at 07:29:35PM +0100, Stefan Richter wrote:
> >> Could you also test one or even better both of:
> >>  - 2.6.19-rc5 plus
> >> http://me.in-berlin.de/~s5r6/linux1394/updates/2.6.19-rc5/2.6.19-rc5_ieee1394_v204_experimental.patch.bz2
> >> (these are the same FireWire drivers as in -rc5-mm2)
> > 
> > the oops disappear
> > 
> >> and/ or
> >>  - 2.6.19-rc5-mm2 minus
> >> http://www.it.kernel.org/pub/linux/kernel/people/akpm/patches/2.6/2.6.19-rc5/2.6.19-rc5-mm2/broken-out/git-ieee1394.patch
> > 
> > the oops is there again.
> > I suppose git-ieee1394 is the one then...
> 
> On the contrary, it's very likely _not_ git-ieee1394.

yup, sorry. That's exactly what I ordered my fingers to type... (damn
fingers).

> > dmesg:
> > http://oioio.altervista.org/linux/2.6.19-rc5-test1-ok
> > http://oioio.altervista.org/linux/2.6.19-rc5-mm2-1-ko
> 
> I will look at it tomorrow.
> 
> > next step (smells like bisection) if for tomorrow :)
> 
> Unless you are eager to get results faster, let me think about where
> this superfluous node_entry could come from. Perhaps a run-time test of
> -mm by myself is in order; I am currently on 2.6.19-rc4 plus that patch
> at me.in-berlin.de. Could spare you a lot of time if I find out more. :-)

No problems, I can wait :) After all I don't have any ieee1394 device
(that's why I was rmmod-ing modules :))
If needed feel free to ask me for a bisection.

-- 
mattia
:wq!



