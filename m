Subject: Re: [PATCH 2.6.14-rc1 11/13] eth1394: workaround for 1394b cards
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <4331BC59.2080201@s5r6.in-berlin.de>
References: <200509172318.j8HNIgcH030784@einhorn.in-berlin.de>
	 <20050921185844.GN1114@conscoop.ottawa.on.ca>
	 <4331BC59.2080201@s5r6.in-berlin.de>
Message-Id: <1127354978.8824.4.camel@mightymouse>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 21 19:10:30 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jody McIntyre <scjody@steamballoon.com>, bcollins@debian.org

On Wed, 2005-09-21 at 22:02 +0200, Stefan Richter wrote:
> Jody McIntyre wrote:
> > +#define ISO_BUF_SIZE	ETHER1394_GASP_BUFFERS *                               \
> > +				min((unsigned int)PAGE_SIZE,                   \
> > +				    2 * (1U << (priv->host->csr.max_rec + 1)))
> 
> Or
> 
> #define ISO_BUF_SIZE(priv) ETHER1394_GASP_BUFFERS * 
>                              \
>                             min((unsigned int)PAGE_SIZE,                \
>                             2 * (1U << ((priv)->host->csr.max_rec + 1)))
> 
> to make it really by the book. :-)

Might I suggest a name like ETHER1394_GASP_BUF_SIZE instead of
ISO_BUF_SIZE?  ISO_BUF_SIZE sounds more generic than it is.

-- 
Steve Kinneberg




