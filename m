From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: cat /dev/dv1394 > pippo.dv --> kernel 2.4.19 crash
Message-ID: <20021013001121.A20136@morpheus>
References: <3DA5FE2B.50708@xmerlin.org> <1034290313.19067.6.camel@kino.dennedy.org> <1034481181.25481.21.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1034481181.25481.21.camel@kino.dennedy.org>; from dan@dennedy.org on Sat, Oct 12, 2002 at 11:53:01PM -0400
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 12 21:12:06 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Christian Zoffoli <czoffoli@xmerlin.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

* Dan Dennedy (dan@dennedy.org) wrote:
> I just noticed in some video recently captured through dv1394 an
> alarming number of bad frames with misplaced blocks. I have not seen
> this many problems before as I normally capture with raw1394, and I
> don't recall seeing an issue with old versions of dv1394. I believe this
> is a bug in dv1394, and I suspect if this surfaced when irq interrupt
> handling changed.

Yes, I think you are on the right track... With the current dv1394
reception code, I think the incoming buffer size is only 16 packets or
so. That means if the recv interrupt task runs 16/8000 sec late, then
we drop packets. Perhaps the new tasklet-based code causes more
latency than before, when we were directly hooked on the IRQ handler.

The "correct" way to handle reception, as I see it, is to use a much
larger buffer (perhaps 1k-16k packets), and only ask for interrupts
every 1000 packets or so, then copy all of the DIF blocks in one large
batch operation. You may want to look at the rawiso code, which
follows this basic design.

I wish I could be of more help but I am very busy with 3D graphics
stuff at the moment...

Regards,
Dan



