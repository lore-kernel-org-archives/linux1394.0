From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: System load on isochronous traffic
Message-ID: <20030616210844.A23296@morpheus>
References: <5586DDC4D6DEF04CA34515FCDA8B718CCCFD@ntexchange.fillfactory.com>
Mime-Version: 1.0
In-Reply-To: <5586DDC4D6DEF04CA34515FCDA8B718CCCFD@ntexchange.fillfactory.com>; from Pieter.Willems@FillFactory.com on Mon, Jun 16, 2003 at 08:59:48AM +0200
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 16 18:09:08 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Willems <Pieter.Willems@FillFactory.com>
Cc: Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

* Pieter Willems (Pieter.Willems@FillFactory.com) wrote:
> When I try to send isochronous packets with a length of 4096, a lot of
> them get dropped or it doesn't work at all.

I think the max packet size you can send is 4088 bytes
(PAGE_SIZE-8). That might work a little better for you.

Sending large packets without doing anything else should not load the
system down. It will stress your PCI bus bandwidth but not the
CPU. (although if you do a printf() for each packet, that will load
the CPU - 8000 printfs per second is a LOT, and will cause bottlenecks
in the VGA console or xterm!)

> Knowing all this, I suppose that the libraw makes a copy from the
> user buffer to the kernel buffer. Isn't there a way that I can realy
> use DMA because I don't want to use the kernel buffer.

raw1394 uses DMA. The data pointer you get in your iso handler is a
pointer to the very same piece of memory from which the 1394 card will
transmit or receive the data.

This is not quite as flexible as DMA from arbitrary user
addresses. (putting the data IN the DMA buffer sometimes requires an
extra copy, since you don't know when the xmit handler will be
called). In the future we may add a more flexible DMA mechanism to
allow you to queue packets from anywhere in the DMA buffer at any
time. This is not currently implemented however.

Regards,
Dan



