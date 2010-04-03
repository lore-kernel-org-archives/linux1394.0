Message-Id: <1270304546.13024.1368127647@webmail.messagingengine.com>
From: "Clemens Ladisch" <clemens@ladisch.de>
MIME-Version: 1.0
References: <4BB4B0BF.7070806@ladisch.de> <4BB5D3A4.7060409@s5r6.in-berlin.de>
Subject: Re: [PATCH 3/4] firewire: ohci: enable 1394a enhancements
In-Reply-To: <4BB5D3A4.7060409@s5r6.in-berlin.de>
Date: Sat, 03 Apr 2010 16:22:26 +0200
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Clemens Ladisch wrote:
> > The OHCI spec says that, if the programPhyEnable bit is set, the driver
> > is responsible for configuring the IEEE1394a enhancements within the PHY
> > and the link consistently.  So do this.
> 
> OK --- I see that this is not just about some options, but we actually
> missed a corner case where the driver actually must do this, according
> to the spec.  Also, it is somewhat reassuring that the spec is
> consistent in this regard in OHCI 1.0, 1.1, and a 1.2 draft.

Are the 1.0/1.2 specs available anywhere?

> > +	if (enable_1394a)
> > +		offset = OHCI1394_HCControlSet;
> > +	else
> > +		offset = OHCI1394_HCControlClear;
> > +	reg_write(ohci, offset, OHCI1394_HCControl_aPhyEnhanceEnable);
> > +
> > +	/* Clean up: configuration has been taken care of. */
> > +	reg_write(ohci, OHCI1394_HCControlClear,
> > +		  OHCI1394_HCControl_programPhyEnable);
> 
> Now the potentially bad news:  Whereas these two reg_write()s are
> correct according to OHCI, which among else says "Generic software
> can only modify [aPhyEnhanceEnable] when the programPhyEnable bit is 1
> and the linkEnable bit is 0".  Several Texas Instruments manuals say
> instead:  "When bits 23 (programPhyEnable) and 17 (linkEnable) are 1,
> the OHCI driver can set [aPhyEnhanceEnable] to 1 to use all IEEE
> 1394a-2000 enhancements".

This might be interpreted as meaning that aPhyEnhanceEnable won't have
an effect until linkEnable is set, i.e., this describes the actual
implementation and is not just copied out of the spec.

> I guess we should just do it the OHCI way unless we see anything go
> wrong on a TI chip as we proceed to test this or after it was released.

My XIO2200A seems to work fine.  But is there any way to confirm from
the controller's behaviour that 1394a is enabled?

> > +	err = ohci_configure_1394a_enhancements(ohci);
> > +	if (err < 0)
> > +		return err;
> 
> Does a failure in ohci_configure_1394a_enhancements() really warrant to
> fail pci_probe (or, less likely, pci_resume)?  This routine seems more
> like something which we should just log a failure warning for and
> attempt to proceed.

An error indicates that some PHY access did not work, i.e., that the
link/PHY connection is broken somehow.  But we could just as well wait
for the following attempt to set LINK_ACTIVE to fail too. :)


Regards,
Clemens



