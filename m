From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Packet per buffer mode
Message-ID: <20030117201552.B22552@morpheus>
References: <1042115885.1750.10.camel@jeckle> <20030115104811.A16468@morpheus> <1042813285.24328.8.camel@jeckle>
Mime-Version: 1.0
In-Reply-To: <1042813285.24328.8.camel@jeckle>; from mxs@adv.sonybpe.com on Fri, Jan 17, 2003 at 02:21:27PM +0000
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 17 17:17:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mathew Spencer <mxs@adv.sonybpe.com>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

* Mathew Spencer (mxs@adv.sonybpe.com) wrote:
> Just a quick update on my progress with eth1394 compatibility with
> Windows.  I now have the ARP request/response working fine (Thanks to
> the guys who implemented dv1394 for the core of that code).  And the
> block write/receive is now working fine for IP packets.

Congratulations!!

> One quick note to Dan, I have not had time yet to look at your packet
> per buffer code added to the trunk..  I will merge my code with the
> correct ISO api at a later date when we have achieved the required level
> of functionality.

Thanks. If you send your code to the list, I will convert it to the
new API for you. (or if you want to wait until you've developed it
further, I can do the conversion later). I would really like to see
the new API adopted for all isochronous applications. (and if it has
limitations that prevent its use for some things, I will try to remove
them).

Dan



