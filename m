Message-ID: <4C0CD411.3060508@ladisch.de>
Date: Mon, 07 Jun 2010 13:12:17 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/2] firewire: ohci: do not enable interrupts without
	the handler
References: <4BD5666C.9020705@ladisch.de>
	<tkrat.1575de70ddfae521@s5r6.in-berlin.de>
In-Reply-To: <tkrat.1575de70ddfae521@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> On 26 Apr 2010, Clemens Ladisch wrote:
> > In theory, none of the interrupts should occur before the link is
> > enabled.  In practice, I'd rather make sure to not set the master
> > interrupt enable bit until we have installed the interrupt handler.
> 
> and proposed to move OHCI1394_masterIntEnable out of the present
> reg_write() into a new one before the HCControl.linkEnable reg_write().
> 
> Why not defer setting /all/ of the bits until right before linkEnable?

Good question.

> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Reviewed-by: Clemens Ladisch <clemens@ladisch.de>



