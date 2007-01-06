Message-ID: <e2d049c50701061054i7d6c5654m16a1844af5cb26aa@mail.gmail.com>
Date: Sat, 6 Jan 2007 11:54:49 -0700
From: "Arthur Moore" <arthur.moore@gmail.com>
Subject: Re: [Freebob-devel] Presonus Firepod dies every once in a while...
In-Reply-To: <459F943B.4080902@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <e2d049c50701052124m243fa7fcl4c719e4050c75050@mail.gmail.com>
	<459F6EBB.3050207@monom.org> <459F943B.4080902@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Daniel Wagner <wagi@monom.org>, freebob-devel@lists.sourceforge.net

Yeah that was me. It looks like it's maybe the same issue as what I'm
experiencing now. I think I may have always have a problem with it.

I will try to apply the debug patch in the next couple of days.

I've tried to set the RT priorities, but am not really sure what I'm
doing on Debian. There's no package for rtirq on Debian, and I've
downloaded it off of their website, but I don't get the same response
from it as appears on the freebob site. I'm using the same
configuration as on the freebob site, and I guess it's working but I'm
not sure. When I run:

/etc/init.d/rtirq status

this is what it says:

  PID CLS RTPRIO  NI PRI %CPU STAT COMMAND
    3 TS       -  19   5  0.0 SN   ksoftirqd/0
    5 TS       -  19   5  0.0 SN   ksoftirqd/1

I looks like it's running, but I'm not able to figure out what has
what irq setting.

Art

On 1/6/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> Daniel Wagner wrote:
> > Arthur Moore wrote:
> >> Trying to figure this out. I've been running the presonus firepod with
> >> freebob and it dies unexpectantly with this error in dmesg:
> >>
> >> ohci1394: fw-host0: Unrecoverable error!
> >> ohci1394: fw-host0: Iso Xmit 0 Context died: ctrl[60649806]
> cmdptr[f000e2c3]
> >
> > The DMA for the iso context does not work anymore. We have seen that
> > kind of error with the Ricoh chipset [1][2]. IRC, it is not resolved
> > yet. I have promised to look into but haven't found the time for it.
> >
> >
> > [1] http://article.gmane.org/gmane.linux.kernel.firewire.devel/7349
> > [2] http://article.gmane.org/gmane.linux.kernel.firewire.user/2174
>
> Arthur, what model + make of FireWire card and chip do you have?
>
> According to the freebob-devel archive, you have an RT kernel. How are
> the priorities set?
>
> And I suppose this posting from 2006-12-28 is yours too:
> http://marc.theaimsgroup.com/?l=freebob-devel&m=116733929028999
> | Being using my Firepod very successfully for about three months with
> | Freebob (using the debian packages from the website). For some reason
> | Jack now hates me. It will start up with the firepod, and then after a
> | few seconds I get the "Aborted" message. No explanation.
> ...
> Did you update the kernel or libraries or something else recently before
> the issue appeared?
>
> If you know how to configure + build + install a kernel from source,
> could you apply the "debug-warn-if-we-sleep-in-an-irq-for-a-long-time"
> patch mentioned in http://bugzilla.kernel.org/show_bug.cgi?id=6070 and
> see if you get those warnings?
> --
> Stefan Richter
> -=====-=-=== ---= --==-
> http://arcgraph.de/sr/
>



