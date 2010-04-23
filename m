Subject: Re: Additional issues with libraw1394 & juju
From: Peter Hurley <phurley@charter.net>
In-Reply-To: <4BD0D6A3.3030302@s5r6.in-berlin.de>
References: <1271959569.3190.377.camel@thor>
	<4BD0A277.9050707@s5r6.in-berlin.de> <1271972395.3190.741.camel@thor>
	<4BD0D6A3.3030302@s5r6.in-berlin.de>
Date: Fri, 23 Apr 2010 19:06:45 -0400
Message-ID: <1272064005.3190.2294.camel@thor>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Peter Hurley wrote:
> > Stefan Richter wrote:
> >>> I'm not sure what the fix is here: should the flush
> >>> timer reset happen *after* determining if a transaction label is
> >>> available (in core-transaction.c/fw_send_request()) or should the label
> >>> mask be cleared (in core-device.c/lookup_existing_device())?
> >> Definitely not the latter.  Transaction layer and node management layer
> >> are not at all connected like that.
> > 
> > My understanding of the overall juju architecture is limited. I assumed
> > that transactions would be aborted for deleted nodes, and remote replies
> > to dead nodes would be ignored.

Stefan:

Thanks for the great overview of the transaction layer and node
management! It really gave me a boost in understanding the overall
architecture. After an all-day debugging session (well, multiple
passes), I've identified the problem and am preparing a patch forthwith.

Regards,
Peter




