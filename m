Message-ID: <1364082865.3437.10.camel@thor.lan>
Subject: Re: [PATCH] firewire: Fix 'failed to read phy reg' on FW643 rev8
From: Peter Hurley <peter@hurleysoftware.com>
Date: Sat, 23 Mar 2013 19:54:25 -0400
In-Reply-To: <514E26E3.3070608@ladisch.de>
References: <1364059839-3335-1-git-send-email-peter@hurleysoftware.com>
	<514E26E3.3070608@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, 2013-03-23 at 23:04 +0100, Clemens Ladisch wrote:
> Peter Hurley wrote:
> > With drivers/firewire/ohci.c instrumented, the error condition [2]
> > indicates the PHY arbitration state machine has timed out prior to
> > enabling PHY LCtrl.
> >
> > Clear the PHY arbitration timeout condition prior to enabling LCtrl.
> >
> > NB: The problem appears to be timing-related as well, since clearing
> > the timeout status before configure_1394a_enhancements() has no effect.
> 
> Probably invalid signals on the data lines during or after the first reset.

Not cabled.

> Unibrain isn't known for doing funny things on their cards.  Is there
> a noisy electrical environment?

No.

> Is there anything specific connected to
> that controller?

No.

I can reproduce this 75% of the time at power-on after
a) force power-off running system
b) kernel oops

FWIW, this same error was reported back in May 2011 here
	http://comments.gmane.org/gmane.linux.kernel.firewire.user/4188

Regards,
Peter Hurley




