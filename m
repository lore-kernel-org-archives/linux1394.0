From: Ben Collins <bcollins@debian.org>
Subject: Re: IRQ rate for DV
Message-ID: <20021024153902.GN25518@phunnypharm.org>
References: <Pine.LNX.4.44.0210241613370.1740-100000@jeckle.adv>
Mime-Version: 1.0
In-Reply-To: <Pine.LNX.4.44.0210241613370.1740-100000@jeckle.adv>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 24 08:40:07 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthew Spencer <mxs@adv.sonybpe.com>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, Oct 24, 2002 at 04:19:23PM +0100, Matthew Spencer wrote:
> 
> Hi all,
> I am now having much more success with the 1394 drivers (after some 
> initial mistakes), but I do have one question.  I asked a while back what 
> the IRQ rate for a live DV stream would be, and the answer came back 'as 
> low as 2 per frame', but what I am actually seeing it ~400 per frame.
> 
> This kind of IRQ rate is killing my system (SA1110 + PCI bridge + OHCI 
> compliant 1394) and the DV is coming back broken (I am assuming because 
> the tasklets are unable to rip the data out of the DMA buffers before they 
> are overwritten).I was wondering if there is anything I may have forgotten 
> to do to achieve a lower IRQ level?

Whoa. I haven't checked on my system, but I can capture full rate DV on
my UltraSPARC while still using X and Mozilla (on 384megs of ram) and
not miss a frame.

Is the OHCI cards IRQ shared with anything else on the system? I worked
on a few embedded systems where a low rate USB device can totally screw
a full rate ethernet device on the same IRQ.

If you do have shared IRQ for the OHCI card, try disabling the other
device, or check the other devices driver to make sure it isn't spending
too much time on false interrupts (the ones that should actually go to
the ohci card).

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



