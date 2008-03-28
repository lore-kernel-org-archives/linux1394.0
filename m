From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH] firewire: fw-ohci: retry setting HCControl registers due
	=?iso-8859-1?q?to=09slow_SClk?= init
Date: Thu, 27 Mar 2008 23:14:57 -0400
References: <200803271758.54579.jwilson@redhat.com>
	<47EC2007.7060505@s5r6.in-berlin.de>
In-Reply-To: <47EC2007.7060505@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200803272314.57945.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Thursday 27 March 2008 06:30:31 pm Stefan Richter wrote:
> Jarod Wilson wrote:
> > I've now witnessed multiple occasions where one of my controllers (a very
> > poorly working JMicron PCIe card) fails to get its registers properly set
> > up in ohci_enable(), apparently due to an occasionally very slow to
> > initiate SClk.
>
> [...]
>
> > --- a/drivers/firewire/fw-ohci.c
> > +++ b/drivers/firewire/fw-ohci.c
> > @@ -1390,6 +1390,8 @@ static int ohci_enable(struct fw_card *card, u32
> > *config_rom, size_t length) {
> >  	struct fw_ohci *ohci = fw_ohci(card);
> >  	struct pci_dev *dev = to_pci_dev(card->device);
> > +	u32 reg = 0;
> > +	int attempts = 0;
>
> for (reg = 0, attempts = 0; ...; attempts++) {
> 	...
> }
>
> is a handy language construct for loops of this kind. :-)

Yeah, that was one of the things I thought could be improved...

> >  	if (software_reset(ohci)) {
> >  		fw_error("Failed to reset ohci card.\n");
> > @@ -1401,16 +1403,26 @@ static int ohci_enable(struct fw_card *card, u32
> > *config_rom, size_t length)
> >  	 * most of the registers.  In fact, on some cards (ALI M5251),
> >  	 * accessing registers in the SClk domain without LPS enabled
> >  	 * will lock up the machine.  Wait 50msec to make sure we have
> > -	 * full link enabled.
> > +	 * full link enabled.  However, with some cards (well, at least
> > +	 * a JMicron PCIe card), we have to try again sometimes.
> >  	 */
> >  	reg_write(ohci, OHCI1394_HCControlSet,
> >  		  OHCI1394_HCControl_LPS |
> >  		  OHCI1394_HCControl_postedWriteEnable);
> >  	flush_writes(ohci);
> > -	msleep(50);
> >
> > -	reg_write(ohci, OHCI1394_HCControlClear,
> > -		  OHCI1394_HCControl_noByteSwapData);
> > +	while (!reg && attempts < 3) {
> > +		msleep(50);
> > +		reg_write(ohci, OHCI1394_HCControlClear,
> > +			  OHCI1394_HCControl_noByteSwapData);
> > +		reg = reg_read(ohci, OHCI1394_HCControlSet);
> > +		attempts++;
> > +	}
>
> Instead of !reg (or reg == 0), we may rather want to test for !(reg &
> (OHCI1394_HCControl_LPS | OHCI1394_HCControl_postedWriteEnable)) or just
> OHCI1394_HCControl_LPS or something like that.  OHCI 1.1. table 5-12
> says that the hardware reset value of several of the bits can be 1.
>
> Why is noByteSwapData being cleared in the loop rather than after or
> before?

And my other thought was that the loop should just look for the initial 
register write to take, rather than prodding noByteSwapData, then proceed 
with everything else, assuming we have a non-zero LPS. Just ran out of time 
to get out an updated version, should get it off shortly...

I'm thinking checking just LPS should be sufficient, at least for the initial 
loop, then maybe double-check both LPS and postedWriteEnable after the loop.

One other thing I wasn't sure of... If the ALI chipset mentioned in the 
comment can safely read the HCControl register before everything else is 
available, we might be able to replace the flush_writes() call with a 
reg_read(ohci, OHCI1394_HCControlSet), and if LPS is already set, skip the 
50ms delay (flush_writes just does a reg_read of the OHCI version register, 
so a reg_read of HCControl should flush writes just as well).

-- 
Jarod Wilson
jwilson@redhat.com



