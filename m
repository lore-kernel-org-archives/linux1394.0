From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: MCAP and iso contexts
Message-ID: <20030716134103.A28181@morpheus>
References: <20030716081638.25698.qmail@webmail10.rediffmail.com> <26591.1058346830@www68.gmx.net> <1058373093.9635.46.camel@stevek.acms.com>
Mime-Version: 1.0
In-Reply-To: <1058373093.9635.46.camel@stevek.acms.com>; from kinnebergsteve@acmsystems.com on Wed, Jul 16, 2003 at 09:31:33AM -0700
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 16 12:41:17 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: a.neundorf-work@gmx.net, Ramanathan Ramakrishnan <asm2raja@rediffmail.com>, linux1394-devel@lists.sourceforge.net

> > > We tried the option of multi-channel receive mode, so that we  
> > > allocate only one context and receive the traffic for the different
> > channels on  
> > > that context. Since the multi-channel rx mode requires that the DMA  
> > > buffer operate in buffer-fill mode, the eth1394 driver was not receiving  
> > > the pkts unless the buffer was getting full. 
>
> This may be a work around, but is less than ideal.  Unlike most
> applications that would use raw1394_iso_recv_flush(), eth1394 does not
> know in advance how many packets it should be getting.  It would have to
> call that function on a periodic basis.

Agree that recv_flush() is a hack; it works (and is necessary for some
applications) but is far less than ideal for you.

I am currently working on the "right" solution: configurable buffer
size for buffer-fill mode. Currently buffer-fill mode won't trigger
the interrupt until a one-page block (4096 bytes) of data is
received. This is a problem for applications like yours that want to
receive small, infrequent packets. The solution is to configure a much
smaller buffer size - say 4 bytes. Then any small packet should trip
the interrupt. (actually, what is the size of the smallest possible
packet you expect to receive?)

I expect to commit code for this by next week.

btw, we use the term "rawiso" for both the kernel-level API
(hpsb_iso_*) and the user-level API (raw1394_iso_*). The user-level
API uses the kernel-level API for its implementation.

Regards,
Dan



