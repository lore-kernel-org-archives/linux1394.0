From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 43247] O2 micro SD/MMC+1394 controller: 1394 device can't work
	(Register access failure)
In-Reply-To: <bug-43247-52301@https.bugzilla.kernel.org/>
References: <bug-43247-52301@https.bugzilla.kernel.org/>
MIME-Version: 1.0
Message-Id: <20120710110216.83BDF11FA14@bugzilla.kernel.org>
Date: Tue, 10 Jul 2012 11:02:16 +0000 (UTC)
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

https://bugzilla.kernel.org/show_bug.cgi?id=43247





--- Comment #19 from jennifer <jennifer.li@o2micro.com>  2012-07-10 11:02:16 ---
(In reply to comment #18)
> > --- Comment #17 from jennifer <jennifer.li@o2micro.com>  2012-07-06 10:14:46 ---
> > (In reply to comment #16)
> > > On Jun 27 bugzilla-daemon@bugzilla.kernel.org wrote:
> > > > https://bugzilla.kernel.org/show_bug.cgi?id=43247
> > > I guess we should nevertheless still try the loop, but I don't have much
> > > hope for that.
> > 
> > Yes, it is unworkable. I have tested it.
> 
> [...]
> > > > This problems happened in the default Linux driver + combination controller
> > > > only. If we have initialed the combo device separately (manually), we didn't
> > > > see the problems. If OS have initialed the combo device, we will see the
> > > > problems.
> [...]
> > > Was your manual initialization done in hardware or by software?  If the
> > > latter,
> > >   - where there steps done in a different oder than the Linux driver does,
> > >   - did you omit steps which the Linux driver performs?
> > 
> > Those steps done in the same order. It was arranged by OS. I didn't modify the
> > Linux OS and it has arrange by default Linux OS.
> 
> I am not sure whether I understood correctly:  Do you mean by that that
> the original Linux driver works for you if you boot Linux but do not let
> the driver be automatically loaded during boot, but instead load the driver
> later by 'modprobe firewire-ohci' after the rest of the system has finished
> booting up?

Yes.

> 
> And if yes, did you also need to load the sdhci-pci driver manually this
> way?  

There are 4 ways which can pass the issue.
1. Load 1394 by OS + Load sdhci-pci by manually.
2. Load sdhci-pci by OS + Load 1394 by manually.
3. Load 1394 by manually + load sdhci-pci by manually.
4. Load sdhci-pci by manually + load 1394 by manually.

> And further, does it matter whether sdhci-pci is loaded before
> firewire-ohci or the other way around?

According to our test result, if we load the driver by manually and the issue
will disappear. It didn't has the relationship about the loaded priority.
But, if we load those drivers by OS and the issue will happen.

-- 
Configure bugmail: https://bugzilla.kernel.org/userprefs.cgi?tab=email
------- You are receiving this mail because: -------
You are on the CC list for the bug.
You are watching the assignee of the bug.



