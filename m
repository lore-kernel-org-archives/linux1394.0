Subject: Re: rawiso update & documentation
References: <20021025233437.A15431@morpheus>
	<3DBADF52.2040609@ict.tuwien.ac.at> <20021026144542.A16521@morpheus>
	<3DBBEBA1.6000108@ict.tuwien.ac.at> <20021027154503.A19415@morpheus>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <20021027154503.A19415@morpheus>
Message-ID: <m3k7k3d1fk.fsf@localhost.localdomain>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 27 13:22:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Manfred Weihs <weihs@ict.tuwien.ac.at>, linux1394-devel@lists.sourceforge.net

Dan Maas <dmaas@maasdigital.com> writes:

[...]

> Question- should the cycle number simply count mod 8000, or should it
> also include some of the 'seconds' bits from the CYCLE_COUNT register?
> (it may be helpful to include the 'seconds' bits for start-on-cycle
> purposes, since OHCI at least requires some of the seconds bits for
> setting when to start/stop DMA)

I would say mod 16 is enough - you only use four bits for cycle count
in the timestamp anyway.  The start-on-cycle should just program the
DMA to start at

        specified-cycle-count + (current-cycle-count & ~15) + 32

The 32 cycles provide some margin, so that we have time to lookup the
current-cycle-count, compute the start time and program the DMA,
before the start cycle occurs.  I really dont see a need for
programming the DMA to start in 1.23 seconds.  Or even simpler, we
could just always start DMA in a cycle where

        cycle-count mod 16 == 0

and the timestamping logic would just start from 0.  Also, see
stream_start_dma() in amdtp.c.

Kristian





