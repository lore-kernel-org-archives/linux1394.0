Message-ID: <514E26E3.3070608@ladisch.de>
Date: Sat, 23 Mar 2013 23:04:19 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: Fix 'failed to read phy reg' on FW643 rev8
References: <1364059839-3335-1-git-send-email-peter@hurleysoftware.com>
In-Reply-To: <1364059839-3335-1-git-send-email-peter@hurleysoftware.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Peter Hurley wrote:
> With drivers/firewire/ohci.c instrumented, the error condition [2]
> indicates the PHY arbitration state machine has timed out prior to
> enabling PHY LCtrl.
>
> Clear the PHY arbitration timeout condition prior to enabling LCtrl.
>
> NB: The problem appears to be timing-related as well, since clearing
> the timeout status before configure_1394a_enhancements() has no effect.

Probably invalid signals on the data lines during or after the first reset.

Unibrain isn't known for doing funny things on their cards.  Is there
a noisy electrical environment?  Is there anything specific connected to
that controller?


Regards,
Clemens



