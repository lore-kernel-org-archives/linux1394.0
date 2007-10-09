Message-ID: <470C05D3.7000804@s5r6.in-berlin.de>
Date: Wed, 10 Oct 2007 00:50:59 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/7] firewire: hack to prevent attempts to use a NULL
	irm_node.
References: <20071006194144.29219.90068.stgit@gandelf.nowhere.earth>
	<20071006202325.29219.47690.stgit@gandelf.nowhere.earth>
	<4708052F.7050504@s5r6.in-berlin.de>
	<20071009212050.GB8543@nan92-1-81-57-214-146.fbx.proxad.net>
In-Reply-To: <20071009212050.GB8543@nan92-1-81-57-214-146.fbx.proxad.net>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Yann Dirson <ydirson@altern.org>
Cc: linux1394-devel@lists.sf.net

Yann Dirson wrote:
> On Sat, Oct 06, 2007 at 11:59:11PM +0200, Stefan Richter wrote:
>> bus management code.  As a bonus, this will prevent NULL pointer
>> dereferences due to card->irm_node == NULL in fw-card.c.
> 
> Switching off BM code would just be not running fw_card_bm_work(), right ?

And make sure that the node capabilities are correctly set in the bus
info block and self IDs.  Compare what the old stack does if ieee1394 is
loaded with disable_irm=1.

> That brings me to another point: nodes vying for IRM, BM, or other
> roles should only be those with the right capability: since we only
> elect as IRM a node with contender bit set, that one is necessarily OK.
> 
> But for the BM, what currently happens is that all nodes try to get
> the role, even those which are not IRM-capable.  That is, only running
> fw_card_bm_work() for cards with contender bit set would be more
> accurate than checking for card->irm_node.

AFAIR the IRM capabilities which are required in OHCI compliant silicon
are also fully sufficient to run bus manager software on it.

...
> But then, shouldn't the HCI driver be able to tell the core what bits
> to set here ?

This is not necessary with OHCI and even TI PCILynx chips because they
always support full bus management (with some of the IRM functions
directly supported by hardware, and the rest of IRM and BM functions to
be provided by the OS).

In case of VHCIs, it's your decision whether the low level tells the
core what a VHCI instance supports, or the core tells the VHCI instance
whether IRM and BM are meant to run on the virtual card or not.  Either
way, if you want to disable BM and IRM, you apparently have to extend
the low-level API accordingly.  On the other hand, leaving IRM and BM
capability always enabled on all virtual cards can't hurt either, can it?

...
> My handbook is Mindshare's
> "Firewire system architecture", and although most parts of it are very
> useful, the chapter on Config ROM looks like an unfinished draft

Some details of the IEEE 1394a related information in the book are
wrong, because it was released before IEEE 1394a went final.  Due to its
age the book also does not cover IEEE 1212-2001 which contains a variety
of changes from its predecessor, IEEE 1212-1994 alias ISO/IEC
13213-1994.  But despite this, the book can still be highly recommended
to every 1394 low-level programmer.
-- 
Stefan Richter
-=====-=-=== =-=- -=-=-
http://arcgraph.de/sr/

