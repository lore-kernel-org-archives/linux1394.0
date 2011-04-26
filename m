Message-ID: <4DB6D292.6030604@ladisch.de>
Date: Tue, 26 Apr 2011 16:11:30 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: octlet AT payloads can be stack-allocated
References: <4DA2B3DC.7010104@ladisch.de>	<4DA2B482.4060701@ladisch.de>	<20110411142651.638311e0@stein>
	<20110422151354.59c7ca77@stein>
In-Reply-To: <20110422151354.59c7ca77@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> ...provided that the allocation persists until the packet was sent out
> to the bus.

Actually, at_context_queue_packet() copies the payload into the DMA
context program, so the original does not need to persist at all.


Regards,
Clemens



