Message-ID: <4BC57646.1070000@ladisch.de>
Date: Wed, 14 Apr 2010 10:01:10 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: ohci: wait for PHY register accesses to complete
References: <tkrat.04471e923fc70368@s5r6.in-berlin.de>
	<4BC57014.10309@ladisch.de>
In-Reply-To: <4BC57014.10309@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> > Instead of a loop, the waiting could probably also be implemented
> > interrupt driven, but why bother.  It would require up and running
> > interrupt handling before the link was fully configured and enabled.
> 
> Something like this would be able to combine polling and interrupts:
> [...]
> I'm not sure if this would be worth the effort.

On further throught, it probably would be, because some client is
waiting for the result.

As for the PHY write, it should be possible to post the new value to
the PHY fast enough so that it should not be necessary to sleep in most
cases.

I'm going to do some measurements ...


Regards,
Clemens



