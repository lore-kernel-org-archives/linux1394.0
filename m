Subject: Re: MCAP and iso contexts
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030716134103.A28181@morpheus>
References: <20030716081638.25698.qmail@webmail10.rediffmail.com>
	 <26591.1058346830@www68.gmx.net> <1058373093.9635.46.camel@stevek.acms.com>
	 <20030716134103.A28181@morpheus>
Message-Id: <1058379466.10240.24.camel@stevek.acms.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 16 11:18:27 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: a.neundorf-work@gmx.net, Ramanathan Ramakrishnan <asm2raja@rediffmail.com>, linux1394-devel@lists.sourceforge.net

On Wed, 2003-07-16 at 10:41, Dan Maas wrote:
> > > > We tried the option of multi-channel receive mode, so that we  
> > > > allocate only one context and receive the traffic for the different
> > > channels on  
> > > > that context. Since the multi-channel rx mode requires that the DMA  
> > > > buffer operate in buffer-fill mode, the eth1394 driver was not receiving  
> > > > the pkts unless the buffer was getting full. 
> >
> > This may be a work around, but is less than ideal.  Unlike most
> > applications that would use raw1394_iso_recv_flush(), eth1394 does not
> > know in advance how many packets it should be getting.  It would have to
> > call that function on a periodic basis.
> 
> Agree that recv_flush() is a hack; it works (and is necessary for some
> applications) but is far less than ideal for you.
> 
> I am currently working on the "right" solution: configurable buffer
> size for buffer-fill mode. Currently buffer-fill mode won't trigger
> the interrupt until a one-page block (4096 bytes) of data is
> received. This is a problem for applications like yours that want to
> receive small, infrequent packets. The solution is to configure a much
> smaller buffer size - say 4 bytes. Then any small packet should trip
> the interrupt. (actually, what is the size of the smallest possible
> packet you expect to receive?)

The data payload for IP over 1394 using async streams should never be
less than 32 bytes (8 for GASP, 4 for encapsulation, and 20 for IP
header).  More generically, though, GASP uses 2 quadlets of overhead, so
the smallest GASP packet will be 3 quadlets for any protocol that uses
GASP.

A question I have, is if eth1394 uses a boat load of little buffers to
make buffer-fill mode work, won't the memory used by the buffer
descriptors be greater than the sum of the buffers themselves if the
buffers are small enough?  Also, is there a limit to the number of
buffer descritors OHCI can handle?

Thanks,
-- 
Steve Kinneberg
ACM Systems, Inc.
(916) 463-7987
kinnebergsteve at acmsystems dot com




