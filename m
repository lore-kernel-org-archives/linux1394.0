Subject: Re: rawiso update & documentation
References: <20021025233437.A15431@morpheus>
	<3DBADF52.2040609@ict.tuwien.ac.at> <20021026144542.A16521@morpheus>
	<3DBBEBA1.6000108@ict.tuwien.ac.at> <20021027154503.A19415@morpheus>
	<m3k7k3d1fk.fsf@localhost.localdomain>
	<20021027164434.B19576@morpheus>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <20021027164434.B19576@morpheus>
Message-ID: <m31y6bv8nt.fsf@localhost.localdomain>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 27 14:08:03 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Kristian Hogsberg <hogsberg@users.sourceforge.net>, Manfred Weihs <weihs@ict.tuwien.ac.at>, linux1394-devel@lists.sourceforge.net

Dan Maas <dmaas@maasdigital.com> writes:

> * Kristian Hogsberg (hogsberg@users.sourceforge.net) wrote:
> > I would say mod 16 is enough - you only use four bits for cycle count
> > in the timestamp anyway.  The start-on-cycle should just program the
> > DMA to start at
> > 
> >         specified-cycle-count + (current-cycle-count & ~15) + 32
> 
> MPEG-2 TS streams need the entire cycle number mod 8000 for
> timestamps... (though maybe they just use the low-order bits, I'm not
> sure)

Okay, but I guess this is not the CIP header then?

> raw1394_iso_xmit/recv_start() will pick a starting cycle if you don't
> specify one. The algorithm works as you describe - start on the
> current cycle number, plus a "few" cycles to allow time for DMA to
> start up.

Great, this scheme works quite nicely in amdtp.c

Kristian




