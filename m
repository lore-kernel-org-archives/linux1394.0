From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: PCILynx questions (rawiso-related)
Message-ID: <20021025164018.A14768@morpheus>
References: <20021025155148.A14600@morpheus> <m37kg6ff41.fsf@DK300KRH.bang-olufsen.dk>
Mime-Version: 1.0
In-Reply-To: <m37kg6ff41.fsf@DK300KRH.bang-olufsen.dk>; from hogsberg@users.sourceforge.net on Fri, Oct 25, 2002 at 10:17:02PM +0200
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 25 13:41:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian Hogsberg <hogsberg@users.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net, weihs@ict.tuwien.ac.at

* Kristian Hogsberg (hogsberg@users.sourceforge.net) wrote:
> I'm not (yet) familiar with the pcilynx, but I recently found the
> specs on TIs website:

Thanks!!! I never could find these on TI's maze-like technical site...

I will give these a good read to see if rawiso will work without
changes...

> tcode, which is short for transaction code, is the only field that is
> present in all ieee1394 packets.  It's defined in the 1394-1995 and is
> a core part of the standard.  The value 0x0a signifies isochronous
> data, other values are used for asynchronous traffic.

OK that makes sense... So it's universal, but I don't need to offer a
setting for it since all isochronous packets are fixed at 0xA.

Dan



