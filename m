Subject: Re: IRQ rate for DV
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20021024124403.A12115@morpheus>
References: <20021024153902.GN25518@phunnypharm.org>
	<Pine.LNX.4.44.0210241649260.1740-100000@jeckle.adv> 
	<20021024124403.A12115@morpheus>
Message-Id: <1035494103.784.64.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 24 14:22:03 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Matthew Spencer <mxs@adv.sonybpe.com>, Ben Collins <bcollins@debian.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2002-10-24 at 12:44, Dan Maas wrote:
> 
> Dan Dennedy and I discovered a problem with dv1394 on the receive
> side. We are using a packet buffer that is much too small. That is why
> you see so many interrupts. Dan D. is working on a fix now.

Yep, and I feel it is close.






