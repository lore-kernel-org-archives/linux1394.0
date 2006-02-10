From: Andrew Morton <akpm@osdl.org>
Subject: Re: 2.6.16-rc2-mm1 -- BUG: warning at
 drivers/ieee1394/ohci1394.c:235/get_phy_reg()
Message-Id: <20060210203715.57b39b0d.akpm@osdl.org>
In-Reply-To: <1139624931.19342.46.camel@mindpipe>
References: <a44ae5cd0602101207s4b2d61d7nc6705067b7913322@mail.gmail.com>
	<20060210122131.4b98cfb4.akpm@osdl.org>
	<1139624931.19342.46.camel@mindpipe>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 10 20:39:23 2006
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Lee Revell <rlrevell@joe-job.com>
Cc: miles.lane@gmail.com, linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net

Lee Revell <rlrevell@joe-job.com> wrote:
>
> On Fri, 2006-02-10 at 12:21 -0800, Andrew Morton wrote:
> > Miles Lane <miles.lane@gmail.com> wrote:
> > >
> > > BUG: warning at drivers/ieee1394/ohci1394.c:235/get_phy_reg()
> > 
> > That's a -mm-only warning telling you that get_phy_reg() is doing a
> > one-millisecond-or-more busywait while local interrupts are disabled.
> > 
> > That's the sort of thing which makes audio developers pursue 1394 developers
> > with sharp sticks.
> 
> Hmm, interesting, did -mm get a "lite" version of Ingo's latency tracer?
> 

ftp://ftp.kernel.org/pub/linux/kernel/people/akpm/patches/2.6/2.6.16-rc2/2.6.16-rc2-mm1/broken-out/debug-warn-if-we-sleep-in-an-irq-for-a-long-time.patch



