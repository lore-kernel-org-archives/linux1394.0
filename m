From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: isochronous bandwith
Message-ID: <20030502163438.A14367@morpheus>
References: <20030502162114.A14245@morpheus> <NDBBLGIKBJENLAMOLFHGCEJGBPAB.mknecht@controlnet.com>
Mime-Version: 1.0
In-Reply-To: <NDBBLGIKBJENLAMOLFHGCEJGBPAB.mknecht@controlnet.com>; from mknecht@controlnet.com on Fri, May 02, 2003 at 01:24:58PM -0700
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  2 13:37:44 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: linux1394-devel@lists.sourceforge.net

* Mark Knecht (mknecht@controlnet.com) wrote:
>    Very interesting info. I'll go do a bit of research. I do not believe
> that our OHCI design works this way, but I shall poke about...

Cool. My experience is limited to OHCI chips by VIA and TI, which both
behave similarly.

Just to clarify, I think the my OHCI cards limit the *total size* of
all packets to be transmitted on one cycle. So if the limit at S100
and 2 channels is 1400 bytes, then you could send two 700-byte
packets, or one 1000-byte packet and one 400-byte packet, etc... I
have not experimented with unequal packet sizes very much, but this
appears to be the case.

Regards,
Dan



