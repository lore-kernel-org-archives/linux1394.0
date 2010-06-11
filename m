Message-ID: <4C11EA4A.5010804@ladisch.de>
Date: Fri, 11 Jun 2010 09:48:26 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH 15/16] firewire: allocate broadcast channel in hardware
References: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
	<1276157325-12606-16-git-send-email-clemens@ladisch.de>
	<4C114F7D.50303@s5r6.in-berlin.de>
In-Reply-To: <4C114F7D.50303@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> The card->driver->get_features hook again.
> 
> card->broadcast_channel_allocated could be changed to an enum {
> BC_NOT_ALLOCATED, BC_ALLOCATED, BC_AUTO_ALLOCATED, }; and the driver
> could initialize it to version >= OHCI_VERSION_1_1 ? BC_AUTO_ALLOCATED :
> BC_NOT_ALLOCATED.

I added this hook because I didn't want the driver to have to know too
much about the innards of the card.

> Hmm.  Maybe I take this patch as well as 11/16 "firewire: add CSR
> PRIORITY_BUDGET support" which added the get_features hook and kill the
> hook myself.

If you're too overworked, I can rewrite these two patches myself until
Monday.


Regards,
Clemens



