Date: Tue, 26 Apr 2011 16:04:37 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: octlet AT payloads can be stack-allocated
Message-ID: <20110426160437.30e4ab62@stein>
In-Reply-To: <20110422151354.59c7ca77@stein>
References: <4DA2B3DC.7010104@ladisch.de> <4DA2B482.4060701@ladisch.de>
	<20110411142651.638311e0@stein> <20110422151354.59c7ca77@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Apr 22 Stefan Richter wrote:
> ...provided that the allocation persists until the packet was sent out
> to the bus.
[...]
> firewire-sbp2's struct sbp2_orb.pointer buffer for 8-byte block write
> requests on the other hand needs to remain slab-allocated in order to
> keep the allocation around until end of AT DMA.

Wrong. #-|  ohci_send_request copies the data, and then the original
can go away immediately.

I'll remove these sentences from the changelog and look into
simplifications for firewire-sbp2 (in a separate patch).
-- 
Stefan Richter
-=====-==-== -=-- ==-=-
http://arcgraph.de/sr/



