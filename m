Message-ID: <47ECB419.6050108@s5r6.in-berlin.de>
Date: Fri, 28 Mar 2008 10:02:17 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: retry setting HCControl registers
	due to slow SClk init
References: <200803271758.54579.jwilson@redhat.com>
	<200803272314.57945.jwilson@redhat.com>
	<200803272329.29863.jwilson@redhat.com>
	<200803272342.02708.jwilson@redhat.com>
In-Reply-To: <200803272342.02708.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> LPS=1 doesn't guarantee SClk has started. 
> Looks like the best way to see if SClk is up and running is to try read a 
> register in the SClk domain and check the value of IntEvent.regAccessFail 
> (assuming I'm reading section 4 of the ohci 1.1 spec correctly), but that's 
> exactly what causes the ALI chipset to lock up. Oops. So I guess the 50msec 
> delay has to stay for now.

Good that you pointed out the SCLK and regAccessFail issue.  Note that
OHCI says that SCLK may even become inactive sometimes after it was
initially enabled.  I shall check all accesses of the registers listed
in OHCI 1.1 chapter 4 WRT how difficult a regAccessFail check might be
to implement for them.

This should be doable for all accesses in nonatomic contexts (i.e.
occasions where the accessor may sleep).  And in atomic contexts, we may
want to resort to busy-waiting for a short while if the success of the
register access is more critical than CPU time.

The only thing that's not clear to me is whether IntEvent.regAccessFail
can be checked immediately after the respective register access.  I
would hope so.

>>>  	 * most of the registers.  In fact, on some cards (ALI M5251),
>>>  	 * accessing registers in the SClk domain without LPS enabled
>>>  	 * will lock up the machine.  Wait 50msec to make sure we have

Now I wonder whether these lock-ups were caused merely by the access of
those registers, or by the incorrect assumption that these accesses
always succeed and subsequent kernel bugs in driver code which depends
on their success.

Does anybody know of a sure way to get an ALi M5251 based card?
-- 
Stefan Richter
-=====-==--- --== ===--
http://arcgraph.de/sr/



