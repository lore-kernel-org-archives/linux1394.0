Message-Id: <200210220105.g9M15nTE010216@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: ohci1394 for CardBus status (was Re: Still EXPERIMENTAL?)
In-Reply-To: <20021021230308.GA21309@codepoet.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 18:07:03 2002
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: bcollins@debian.org, andersen@codepoet.org

On 21 Oct, Erik Andersen wrote:
> On Mon Oct 21, 2002 at 06:46:13PM -0400, Ben Collins wrote:
>> Besides that, I've never see any patches relating to this. I'd love for
>> cardbus support to be in the kernel, but it seems everyone wants to rely
>> on the ohci1394_cb stuff, and so nothing ever gets back to us.

I'm actually using both the pcmcia-cs drivers and the 2.4 style
CardBus driver, just out of curiosity. The reaction of the
pcmcia-cs variant to hot-eject is even more harsh than that of
ohci1394 + kernel-pcmcia. The former crashes instantly somewhere
in the swapper (that's what I see for a moment in the text
console; a serial console would be needed to find out). The
latter does no harm until you attempt to re-use the driver by a
second insertion, which still does not necessarily lock up the
whole system.

As for the suspend/resume: While we are used to the fact that
other cards (and drivers) wake up fine after suspend/resume,
there is no guarantee that *every* CardBus card can do this.
(Or is this a requirement to call it 'CardBus card'? --- Wrong
mailing list, sorry to bother you.)

So far the pcmcia-cs stub drivers improve nothing in the suspend/
resume behaviour except for a printk, BTW.

> Nope.  I took a look at porting the ohci1394_cb stuff, but it was

No need to do it yourself. (A backport is already there for those
who need it. I grabbed the patch from this list and archived it
on my webpage.)

> going to be messy and I prefer to not have pcmcia-cs get
> involved.  I just use the 1394 stuff (as provided via the daily
> snapshots or more recently cvsweb tarballs).  I have pcmcia-cs
> configured to ignore cardbus stuff and I use the hotplug driver
> to do on-demand driver loading.  It works great (esp w/my hotplug
> scsi patches).  Except when doing a resume, when it locks up my
> Dell laptop.

Well, I see just the 1394 subsystem stuck in a less than useful
state here --- nodes cannot be reached, bus topology changes are
not recognized anymore --- but I can still unload raw1394 and
ohci1394 safely. Except if sbp2 is also present, which regularly
leads to a catch 22 with reboot as last resort. Other high level
drivers may be less critical here, as raw1394 is.

But, however dangerous resume and eject are, the currently
necessary workaround is trivial.
-- 
Stefan Richter
-=====-=--=- =-=- =-==-
http://arcgraph.de/sr/




