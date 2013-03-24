Message-ID: <1364154869.3204.7.camel@thor.lan>
Subject: Re: [PATCH] firewire: Fix 'failed to read phy reg' on FW643 rev8
From: Peter Hurley <peter@hurleysoftware.com>
Date: Sun, 24 Mar 2013 15:54:29 -0400
In-Reply-To: <1364082865.3437.10.camel@thor.lan>
References: <1364059839-3335-1-git-send-email-peter@hurleysoftware.com>
	<514E26E3.3070608@ladisch.de> <1364082865.3437.10.camel@thor.lan>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, 2013-03-23 at 19:54 -0400, Peter Hurley wrote:
> On Sat, 2013-03-23 at 23:04 +0100, Clemens Ladisch wrote:
> > Peter Hurley wrote:
> > > With drivers/firewire/ohci.c instrumented, the error condition [2]
> > > indicates the PHY arbitration state machine has timed out prior to
> > > enabling PHY LCtrl.
> > >
> > > Clear the PHY arbitration timeout condition prior to enabling LCtrl.
> > >
> > > NB: The problem appears to be timing-related as well, since clearing
> > > the timeout status before configure_1394a_enhancements() has no effect.
> > 
> > Probably invalid signals on the data lines during or after the first reset.
> 
> Not cabled.
> 
> > Unibrain isn't known for doing funny things on their cards.  Is there
> > a noisy electrical environment?
> 
> No.
> 
> > Is there anything specific connected to
> > that controller?
> 
> No.
> 
> I can reproduce this 75% of the time at power-on after
> a) force power-off running system
> b) kernel oops

Sorry Stefan,

This patch is an insufficient fix.

It is timing related. Currently, it looks like the PHY core of the
FW643E-2 is timing from the start of LPS to completing the 1394a
enhancement enable.

If I put a printk in that interval, I can trigger this with 100%
repeatability.

If I put a msleep(1) in that interval, the first selfid fails with
"inconsistent self IDs" (why are there 4 failures with the same
printk?!?)

I'll let you know when this is actually fixed :)

Regards,
Peter Hurley






