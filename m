Message-ID: <4331BC59.2080201@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2.6.14-rc1 11/13] eth1394: workaround for 1394b cards
References: <200509172318.j8HNIgcH030784@einhorn.in-berlin.de> <20050921185844.GN1114@conscoop.ottawa.on.ca>
In-Reply-To: <20050921185844.GN1114@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 21 13:04:02 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jody McIntyre <scjody@steamballoon.com>, bcollins@debian.org

Jody McIntyre wrote:
> +#define ISO_BUF_SIZE	ETHER1394_GASP_BUFFERS *                               \
> +				min((unsigned int)PAGE_SIZE,                   \
> +				    2 * (1U << (priv->host->csr.max_rec + 1)))

Or

#define ISO_BUF_SIZE(priv) ETHER1394_GASP_BUFFERS * 
                             \
                            min((unsigned int)PAGE_SIZE,                \
                            2 * (1U << ((priv)->host->csr.max_rec + 1)))

to make it really by the book. :-)
-- 
Stefan Richter
-=====-=-=-= =--= =-=-=
http://arcgraph.de/sr/



