From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Minimize the latancy of DVTS
Message-ID: <20030226232420.A23693@morpheus>
References: <OFE8E3671A.A930B530-ONC1256CD9.00488BF2@guardianit.se> <1046279403.12562.494.camel@kino.dennedy.org> <20030226182811.A23007@morpheus> <1046318629.1894.70.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1046318629.1894.70.camel@kino.dennedy.org>; from dan@dennedy.org on Wed, Feb 26, 2003 at 11:03:49PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 20:25:08 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Mathias Sundman <Mathias.Sundman@sungard.se>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

* Dan Dennedy (dan@dennedy.org) wrote:
> video1394 uses the current value of cycle time register in the
> interrupt handler.

Which is the wrong approach - there is no guarantee the cycle time
register or IRQ handler will run in tight sync with packet processing.
This is why DV with video1394 is so unreliable.

The "right" approach (or at least the best one I know of :), used by
dv1394 and rawiso, is to use start-on-cycle to get the first timestamp
right, then increment once per packet, and double-check against the
xferstatus/timestamp field in recently-sent DMA descriptors. This
works even with an arbitrary amount of latency in IRQ processing.

Dan



