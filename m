From: Dan Maas <dmaas@maasdigital.com>
Subject: PCILynx questions (rawiso-related)
Message-ID: <20021025155148.A14600@morpheus>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 25 12:52:04 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: weihs@ict.tuwien.ac.at

I have some questions for anyone familiar with the PCILynx...

First, how does it handle isochronous headers?

As I read the OHCI spec, when transmitting isochronous packets, the
isochronous headers must be sent with a special DMA descriptor
(Output-more-immediate), so they cannot be embedded in the packet
buffer... This has implications for the rawiso API: currently the
isochronous header is NOT included in the packet buffer, and the
components of the isochronous header (tag, sy, etc) are supplied in a
separate API call when queueing a packet for transmission. Will this
be suitable for PCILynx?

On the reception side, OHCI provides a choice of either writing the
isochronous header into the packet buffer, or discarding it. Currently
the rawiso API discards headers, but I am probably going to switch to
keeping the headers so that applications can have access to the
tag/sy/etc fields... I am wondering whether this will work for
PCILynx. Could keeping or discarding headers be a run-time option?

Finally, is "tcode" an OHCI-specific concept, or does PCILynx use it
also?

I expect we may go through some initial API instability as more people
start to make use of the code. But I'd like to declare it "frozen" as
soon as possible; I hate it when APIs change unexpectedly =).

Regards,
Dan



