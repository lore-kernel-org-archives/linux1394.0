From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: OHCI DMA context program memory format?
Message-ID: <20021205095033.A27984@morpheus>
References: <20021205061515.8555.qmail@web15105.mail.bjs.yahoo.com>
Mime-Version: 1.0
In-Reply-To: <20021205061515.8555.qmail@web15105.mail.bjs.yahoo.com>; from woodhead_woodhead@yahoo.com.cn on Thu, Dec 05, 2002 at 02:15:15PM +0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec  5 06:51:07 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: fang peng <woodhead_woodhead@yahoo.com.cn>
Cc: linux1394-devel@lists.sourceforge.net

* fang peng (woodhead_woodhead@yahoo.com.cn) wrote:
>     THe two descriptor OUTPUT_LAST_IMMEDIATE and
> OUTPUT_MOREIMMEDIATE includes 8 quadlets which reside
> in little-endian host memory, first 4 quadlets is for
> some information element, and the second 4 quadlet is
> a non-standard 1394 packet. 
>      What endian the descriptor context use?

In my own code (dv1394 and rawiso), all DMA descriptors are stored in
little-endian byte order. This seems to work on most platforms. (x86
and UltraSPARC at least, there may be some issues on PowerPC depending
on how the PCI bus is set up).

Endianness is not relevant for packet data payloads, since they are
simply opaque streams of bytes at this level.

Regards,
Dan



