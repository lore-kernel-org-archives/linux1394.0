From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 43247] O2 micro SD/MMC+1394 controller: 1394 device can't work
	(Register access failure)
In-Reply-To: <bug-43247-52301@https.bugzilla.kernel.org/>
References: <bug-43247-52301@https.bugzilla.kernel.org/>
MIME-Version: 1.0
Message-Id: <20120701110155.F3B3E11FA5D@bugzilla.kernel.org>
Date: Sun,  1 Jul 2012 11:01:55 +0000 (UTC)
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

https://bugzilla.kernel.org/show_bug.cgi?id=43247





--- Comment #16 from Stefan Richter <stefanr@s5r6.in-berlin.de>  2012-07-01 11:01:55 ---
On Jun 27 bugzilla-daemon@bugzilla.kernel.org wrote:
> https://bugzilla.kernel.org/show_bug.cgi?id=43247
> 
> --- Comment #15 from jennifer <jennifer.li@o2micro.com>  2012-06-27 06:31:50 ---
> (In reply to comment #14)
> Thanks for your reply!
> > Sorry for the delay.  The next step would be to test the suggestion from
> > Clemens, May 28, of a limited loop over
> >   - soft reset
> 
> Jennifer: I have added the soft reset before and it looks unworkable.
> 
> >   - perhaps an added wait
> >   - request LPS on
> >   - wait
> >   - check LPS
> >   - read cycle timer, check regAccessFail
> > in ohci_enable.  I shall write a patch for testing when I get some
> > spare time.

I guess we should nevertheless still try the loop, but I don't have much
hope for that.

> > However
> >   1. the prior reports about failure to access SBP-2 storage devices
> >   (everything up until SBP-2 login exclusive did actually work, only one
> >   of the steps during login did not proceed) still let me suspect that the
> >   issue is not entirely localized to the phy--link interface state;

On the other hand, Cyril's new report shows the symptoms of a completely
disabled phy--link interface.
http://marc.info/?l=linux1394-devel&m=134074880424956

> >   2. what if the mentioned loop never gets past reading the cycle timer
> >   without regAccessFail?
> 
> Jennifer: I don't understand this question. If we didn't have the
> "regAccessFail" message and we didn't have the 1394 problem. 

It was a hypothetical question regrading what might happen with the above
mentioned loop.

> > Could there be an interaction between initialization of the two or three
> > functions of the combination controller?  (FireWire OHCI 1217:13f7 rev 05
> > and SDHCI 1217:8321 rev 05; or FireWire OHCI 1217:11f7 rev 05 and SDHCI
> > 1217:8320 rev 5 and Mass storage controller 1217:8330 rev 05)
> 
> This problems happened in the default Linux driver + combination controller
> only. If we have initialed the combo device separately (manually), we didn't
> see the problems. If OS have initialed the combo device, we will see the
> problems.
> Linux have the default 1394 and SD driver only. So, we didn't meet the problems
> in (Mass storage controller 1217:8330 rev 05+FireWire OHCI 1217:13f7 rev 05)

Was your manual initialization done in hardware or by software?  If the
latter,
  - where there steps done in a different oder than the Linux driver does,
  - did you omit steps which the Linux driver performs?

-- 
Configure bugmail: https://bugzilla.kernel.org/userprefs.cgi?tab=email
------- You are receiving this mail because: -------
You are on the CC list for the bug.



