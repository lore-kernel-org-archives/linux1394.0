From: Jody McIntyre <linux1394@modernduck.com>
Subject: Re: incorrect "unsolicited response packet received" on connection
Message-ID: <20050111212832.GJ17120@conscoop.ottawa.on.ca>
References: <20050110173235.GU26167@conscoop.ottawa.on.ca> <b2971d463d6eb2f2641fa7e38b9d157a@localhost>
Mime-Version: 1.0
In-Reply-To: <b2971d463d6eb2f2641fa7e38b9d157a@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 11 13:29:12 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, Jan 10, 2005 at 10:01:03PM +0100, Stefan Richter wrote:

> Yes, the DBGMSG pulls something from the end of the received data. But 
> the tLabel is actually located in the first header quadlet according 
> to OHCI 1.1 figure 8-7 ff. Is the attached patch correct? If yes, it 
> should be applied to trunk as well as branches/linux-2.4.

The patch works for me, but I am unsure it will work on no_header_swap
machines.  I don't know enough about that problem, nor do I have any
affected hardware.

I'll hopefully have time to work on the underlying issue tomorrow.  One
more data point is that local packets work fine.

In future, please send patches inline.

Thanks,
Jody

> 
> <dbgmsg-ohci1394.diff>
> 
> [ieee1394_core bogosity]
> >Has anyone else seen anything like this?  This is with r1241.
> 
> I did not, but I could imagine a number of other users did --- if this 
> is by chance somehow related to the countless reports of sbp2/scsi 
> transport failures...
> -- 
> Stefan Richter
> -=====-=-=-= ---= -=-=-
> http://arcgraph.de/sr/



-- 



