Subject: Re: PCILynx questions (rawiso-related)
References: <20021025155148.A14600@morpheus>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <20021025155148.A14600@morpheus>
Message-ID: <m37kg6ff41.fsf@DK300KRH.bang-olufsen.dk>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 25 13:18:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net, weihs@ict.tuwien.ac.at

Dan Maas <dmaas@maasdigital.com> writes:

> I have some questions for anyone familiar with the PCILynx...

I'm not (yet) familiar with the pcilynx, but I recently found the
specs on TIs website:

http://focus.ti.com/docs/apps/catalog/resources/appnoteabstract.jhtml?abstractName=scpa020a

[...]

> Finally, is "tcode" an OHCI-specific concept, or does PCILynx use it
> also?

tcode, which is short for transaction code, is the only field that is
present in all ieee1394 packets.  It's defined in the 1394-1995 and is
a core part of the standard.  The value 0x0a signifies isochronous
data, other values are used for asynchronous traffic.

Kristian




