From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH] firewire: fw-ohci: retry setting HCControl registers due
	=?iso-8859-1?q?to=09slow_SClk?= init
Date: Thu, 27 Mar 2008 23:42:02 -0400
References: <200803271758.54579.jwilson@redhat.com>
	<200803272314.57945.jwilson@redhat.com>
	<200803272329.29863.jwilson@redhat.com>
In-Reply-To: <200803272329.29863.jwilson@redhat.com>
MIME-Version: 1.0
Message-Id: <200803272342.02708.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>

On Thursday 27 March 2008 11:29:29 pm Jarod Wilson wrote:
> On Thursday 27 March 2008 11:14:57 pm Jarod Wilson wrote:
> > On Thursday 27 March 2008 06:30:31 pm Stefan Richter wrote:
> > > Jarod Wilson wrote:
> > > > I've now witnessed multiple occasions where one of my controllers (a
> > > > very poorly working JMicron PCIe card) fails to get its registers
> > > > properly set up in ohci_enable(), apparently due to an occasionally
> > > > very slow to initiate SClk.
>
> [...]
>
> > > > @@ -1401,16 +1403,26 @@ static int ohci_enable(struct fw_card *card,
> > > > u32 *config_rom, size_t length)
> > > >  	 * most of the registers.  In fact, on some cards (ALI M5251),
> > > >  	 * accessing registers in the SClk domain without LPS enabled
> > > >  	 * will lock up the machine.  Wait 50msec to make sure we have
>
> [...]
>
> > One other thing I wasn't sure of... If the ALI chipset mentioned in the
> > comment can safely read the HCControl register before everything else is
> > available, we might be able to replace the flush_writes() call with a
> > reg_read(ohci, OHCI1394_HCControlSet), and if LPS is already set, skip
> > the 50ms delay (flush_writes just does a reg_read of the OHCI version
> > register, so a reg_read of HCControl should flush writes just as well).
>
> Best as I can tell, yeah, this should be perfectly safe, since the
> HCControl register isn't in the SClk domain. Adding this to the patch
> too...

Here I go correcting myself again. LPS=1 doesn't guarantee SClk has started. 
Looks like the best way to see if SClk is up and running is to try read a 
register in the SClk domain and check the value of IntEvent.regAccessFail 
(assuming I'm reading section 4 of the ohci 1.1 spec correctly), but that's 
exactly what causes the ALI chipset to lock up. Oops. So I guess the 50msec 
delay has to stay for now.

-- 
Jarod Wilson
jwilson@redhat.com



