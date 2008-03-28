From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH] firewire: fw-ohci: retry setting HCControl registers due
	to slow SClk init
Date: Fri, 28 Mar 2008 10:15:24 -0400
References: <200803271758.54579.jwilson@redhat.com>
	<200803272342.02708.jwilson@redhat.com>
	<47ECB419.6050108@s5r6.in-berlin.de>
In-Reply-To: <47ECB419.6050108@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200803281015.24557.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Friday 28 March 2008 05:02:17 am Stefan Richter wrote:
> Jarod Wilson wrote:
> > LPS=1 doesn't guarantee SClk has started.
> > Looks like the best way to see if SClk is up and running is to try read a
> > register in the SClk domain and check the value of IntEvent.regAccessFail
> > (assuming I'm reading section 4 of the ohci 1.1 spec correctly), but
> > that's exactly what causes the ALI chipset to lock up. Oops. So I guess
> > the 50msec delay has to stay for now.
>
> Good that you pointed out the SCLK and regAccessFail issue.  Note that
> OHCI says that SCLK may even become inactive sometimes after it was
> initially enabled.  I shall check all accesses of the registers listed
> in OHCI 1.1 chapter 4 WRT how difficult a regAccessFail check might be
> to implement for them.
>
> This should be doable for all accesses in nonatomic contexts (i.e.
> occasions where the accessor may sleep).  And in atomic contexts, we may
> want to resort to busy-waiting for a short while if the success of the
> register access is more critical than CPU time.

Sounds good to me. Something along these lines *could* be related to the 
ongoing issues with this jmicron card... I'm doing some more prodding on that 
thing today...

> The only thing that's not clear to me is whether IntEvent.regAccessFail
> can be checked immediately after the respective register access.  I
> would hope so.

That was my assumption/hope as well. If not, it would seem to be a lot less 
useful.

> >>>  	 * most of the registers.  In fact, on some cards (ALI M5251),
> >>>  	 * accessing registers in the SClk domain without LPS enabled
> >>>  	 * will lock up the machine.  Wait 50msec to make sure we have
>
> Now I wonder whether these lock-ups were caused merely by the access of
> those registers, or by the incorrect assumption that these accesses
> always succeed and subsequent kernel bugs in driver code which depends
> on their success.

That could well be -- the assumption that setting, say, LPS was successful if 
it wasn't, then trying subsequent register writes could certainly lead to 
hangs as well.

> Does anybody know of a sure way to get an ALi M5251 based card?

And do they even exist as a stand-alone PCI board or must one get an ALi 
chipset motherboard with one integrated?

-- 
Jarod Wilson
jwilson@redhat.com



