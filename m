Date: Thu, 6 Mar 2014 19:26:28 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: ohci: ensure phy-link interface reset before
	LPS enable
Message-ID: <20140306192628.3ec674db@stein>
In-Reply-To: <5317375D.40601@hurleysoftware.com>
References: <1393277903-4161-1-git-send-email-peter@hurleysoftware.com>
	<1393340264-5537-1-git-send-email-peter@hurleysoftware.com>
	<20140302125259.0bdc6f4d@stein>
	<53132516.9020003@hurleysoftware.com>
	<20140302144403.35bd35bd@stein> <20140302163511.342b13da@stein>
	<5317375D.40601@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

On Mar 05 Peter Hurley wrote:
> On 03/02/2014 10:35 AM, Stefan Richter wrote:
> > When ohci_enable() is entered, which happens in the pci_driver.probe and
> > .resume methods of firewire-ohci, LPS surely starts out disabled.  Hence
> > when ohci_enable raises LPS, the phy-link interface comes out of reset
> > state or, most likely, out of disabled state.
[...]
> Maybe we should assert that before performing the reset?

I was wrong:  The firmware (notably Apple's) or init_ohci1394_dma.c may
have enabled and used the phy--link interface before fw-ohci.  I don't
know though whether this constitutes a reason to reset the interface.

> > Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> > ---
> >   drivers/firewire/ohci.c |    5 ++++-
> >   1 file changed, 4 insertions(+), 1 deletion(-)
> >
> > --- a/drivers/firewire/ohci.c
> > +++ b/drivers/firewire/ohci.c
> > @@ -2302,8 +2302,11 @@ static int ohci_enable(struct fw_card *c
> >   	 *
> >   	 * But do not wait for 50msec on Agere/LSI cards.  Their phy
> >   	 * arbitration state machine may time out during such a long wait.
> 
> I think we should remove the above comment until I can reproduce
> the failure and discover the underlying problem.

I will rework "firewire: ohci: fix probe failure with Agere/LSI
controllers".

> > +	 *
> > +	 * Raise LPS >T_LPS_RESET (2.75 us) after software_reset() to
> > +	 * ensure cleanly reset state of the phy-link interface.
> >   	 */
> > -
> > +	udelay(3);
> 
> I have no idea how accurate udelay() is; maybe this should be udelay(5)
> to be certain that at least 2.75us have elapsed?

Sounds reasonable.
-- 
Stefan Richter
-=====-====- --== --==-
http://arcgraph.de/sr/



