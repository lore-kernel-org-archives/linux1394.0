Message-ID: <1364329857.3866.36.camel@thor.lan>
Subject: Re: [PATCH 3/3] firewire: WARN() for PHY regs read/write failures
From: Peter Hurley <peter@hurleysoftware.com>
Date: Tue, 26 Mar 2013 16:30:57 -0400
In-Reply-To: <20130326211456.269dc75d@stein>
References: <1364313248-3701-1-git-send-email-peter@hurleysoftware.com>
	<1364313248-3701-3-git-send-email-peter@hurleysoftware.com>
	<20130326211456.269dc75d@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 2013-03-26 at 21:14 +0100, Stefan Richter wrote:
> On Mar 26 Peter Hurley wrote:
> > The stack trace provided with WARN() is an invaluable tool in
> > determining the basis and cause of PHY regs read/write failures.
> > 
> > Use the printk format version to provide diagnostic information.
> > 
> > Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
> 
> Do we want all the rest that WARN does?  It taints the kernel --- although
> at a rather harmless level which for example does not switch off lockdep.
> And its general use is to inform users that a kernel bug happened, which
> may or may not be the case with the remaining occurrences of phy reg
> access timeouts.
>
> How about you just add the addr and val printouts to the current printks,
> and then a plain dump_stack()?

I'll do that.

> > ---
> >  drivers/firewire/ohci.c | 7 +++++--
> >  1 file changed, 5 insertions(+), 2 deletions(-)
> > 
> > diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
> > index 6001bbe..7734f50 100644
> > --- a/drivers/firewire/ohci.c
> > +++ b/drivers/firewire/ohci.c
> > @@ -57,6 +57,9 @@
> >  #define ohci_info(ohci, f, args...)	dev_info(ohci->card.device, f, ##args)
> >  #define ohci_notice(ohci, f, args...)	dev_notice(ohci->card.device, f, ##args)
> >  #define ohci_err(ohci, f, args...)	dev_err(ohci->card.device, f, ##args)
> > +#define ohci_WARN(ohci, cond, f, args...)				       \
> > +		WARN(cond, "%s %s:" f, dev_driver_string(ohci->card.device),   \
> > +		     dev_name(ohci->card.device), ##args)
> 
> I don't like a macro being introduced for that purpose.

It's modelled on dev_WARN().

I was planning on fixing dev_WARN() to include the dev_name() and use
the macro to isolate the changes, but that won't be necessary now.





