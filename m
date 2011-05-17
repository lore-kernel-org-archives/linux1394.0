Date: Tue, 17 May 2011 22:36:18 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH RFC 0/3] call dma_sync_* on the streaming DMA mappings
	for iso packets
Message-ID: <20110517223618.43633eee@stein>
In-Reply-To: <4DCAAEFF.8060907@ladisch.de>
References: <4DC960B2.40406@ladisch.de> <20110510203826.17d1ad91@stein>
	<4DCAAEFF.8060907@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On May 11 Clemens Ladisch wrote:
> Stefan Richter wrote:
> >   - Without having thought deeply about it:  Can't we sync in
> >     dequeue_event (IR) and queue_iso (IT)?  
> 
> dequeue_event should be possible, but as for queue_iso, the API allows
> filling the payoad buffer after queueing the packet.  (I don't know if
> anybody does this, though.)

Queuing IT buffers before they are filled sounds unreliable.  The
application program would race with the controller's DMA.  Real
controllers' IT FIFOs are not particularly deep --- 8 kByte at best, 2
kByte in most controllers --- but still.

So, how motivated are we to start to support the use case of "I have got a
non-coherent architecture, know my controller's IT DMA intimately enough,
and want to fill IT buffers after they were queued in a userspace driver"?
-- 
Stefan Richter
-=====-==-== -=-= =---=
http://arcgraph.de/sr/



