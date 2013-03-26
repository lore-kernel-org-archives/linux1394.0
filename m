Message-ID: <1364306830.12229.14.camel@thor.lan>
Subject: Re: [PATCH] firewire: Fix 'failed to read phy reg' on FW643 rev8
From: Peter Hurley <peter@hurleysoftware.com>
Date: Tue, 26 Mar 2013 10:07:10 -0400
In-Reply-To: <20130326141643.12ab44f7@stein>
References: <1364059839-3335-1-git-send-email-peter@hurleysoftware.com>
	<514E26E3.3070608@ladisch.de> <1364082865.3437.10.camel@thor.lan>
	<1364154869.3204.7.camel@thor.lan> <20130326141643.12ab44f7@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 2013-03-26 at 14:16 +0100, Stefan Richter wrote:
> On Mar 24 Peter Hurley wrote:
> > This patch is an insufficient fix.
> > 
> > It is timing related. Currently, it looks like the PHY core of the
> > FW643E-2 is timing from the start of LPS to completing the 1394a
> > enhancement enable.
> 
> What if you configure firewire-ohci to be loaded with quirks=8?

I already fixed it; I just haven't pushed the patch up yet.

It turns out the 50ms initial wait for LPS is way too long for the LSI
PHY. It turns over in 1ms.

And it is definitely timing LPS-->Link Active. It signals a PHY
arbitration state machine timeout if Link Active isn't raised within
some unspecified time value (it's certainly not MAX_ARB_STATE_TIMEOUT).

The reason why I specifically wrote 'the LSI PHY' above is because the
patch also fixes a long-standing problem initializing the FW323 (rev 70)
as well.

Regularly but without more specific pattern, when booting the FW323, the
BM lock would fail with timeout [1]. I assumed it was the TI at the
other end. Nope.

Regards,
Peter Hurley


[1] Typical BM lock failure message

[    6.056022] firewire_core 0000:07:06.0: BM lock failed (timeout), making local node (ffc0) root




