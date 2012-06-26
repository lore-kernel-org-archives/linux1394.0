Date: Tue, 26 Jun 2012 22:13:57 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [Bug 43247] O2 micro SD/MMC+1394 controller: 1394 device can't
	work (Register access failure)
Message-ID: <20120626221357.3e13fced@stein>
In-Reply-To: <20120619020531.424BC11FE20@bugzilla.kernel.org>
References: <bug-43247-4803@https.bugzilla.kernel.org/>
	<20120619020531.424BC11FE20@bugzilla.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bugzilla-daemon@bugzilla.kernel.org, linux1394-devel@lists.sourceforge.net

On Jun 19 bugzilla-daemon@bugzilla.kernel.org wrote:
> https://bugzilla.kernel.org/show_bug.cgi?id=43247
> 
> --- Comment #13 from jennifer <jennifer.li@o2micro.com>  2012-06-19 02:05:31 ---
> Hi, 
> 
> Does anyone have any suggestions about this issue?

Sorry for the delay.  The next step would be to test the suggestion from
Clemens, May 28, of a limited loop over
  - soft reset
  - perhaps an added wait
  - request LPS on
  - wait
  - check LPS
  - read cycle timer, check regAccessFail
in ohci_enable.  I shall write a patch for testing when I get some
spare time.

However
  1. the prior reports about failure to access SBP-2 storage devices
  (everything up until SBP-2 login exclusive did actually work, only one
  of the steps during login did not proceed) still let me suspect that the
  issue is not entirely localized to the phy--link interface state;
  2. what if the mentioned loop never gets past reading the cycle timer
  without regAccessFail?

Could there be an interaction between initialization of the two or three
functions of the combination controller?  (FireWire OHCI 1217:13f7 rev 05
and SDHCI 1217:8321 rev 05; or FireWire OHCI 1217:11f7 rev 05 and SDHCI
1217:8320 rev 5 and Mass storage controller 1217:8330 rev 05)
-- 
Stefan Richter
-=====-===-- -==- ==-=-
http://arcgraph.de/sr/



