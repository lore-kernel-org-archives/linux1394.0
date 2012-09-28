Date: Fri, 28 Sep 2012 11:21:48 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: firewire: fw-ohci: Bug fixes for packet-per-buffer support
Message-ID: <20120928112148.4c52fc91@stein>
In-Reply-To: <20120928081747.GA31507@elgon.mountain>
References: <20120928081747.GA31507@elgon.mountain>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Carpenter <dan.carpenter@oracle.com>
Cc: dcm@MIT.EDU, linux1394-devel@lists.sourceforge.net

On Sep 28 Dan Carpenter wrote:
> [ This is very old code ].
> 
> Hello David Moore,
> 
> The patch bcee893c6cba: "firewire: fw-ohci: Bug fixes for
> packet-per-buffer support" from Dec 19, 2007, leads to the following
> Smatch warning:
> drivers/firewire/ohci.c:3308 queue_iso_packet_per_buffer()
> 	 warn: potential divide by zero bug.
> 
> drivers/firewire/ohci.c
>   3297          /*
>   3298           * The OHCI controller puts the isochronous header and trailer in the
>   3299           * buffer, so we need at least 8 bytes.
>   3300           */
>   3301          packet_count = packet->header_length / ctx->base.header_size;
>   3302          header_size  = max(ctx->base.header_size, (size_t)8);
>   3303  
>   3304          /* Get header size in number of descriptors. */
>   3305          header_z = DIV_ROUND_UP(header_size, sizeof(*d));
>   3306          page     = payload >> PAGE_SHIFT;
>   3307          offset   = payload & ~PAGE_MASK;
>   3308          payload_per_buffer = packet->payload_length / packet_count;
>                                                               ^^^^^^^^^^^^
> Smatch thinks this comes from the user and can be zero.  (It requires
> that the database is set up to see this warning).

This is used via firewire-core's fw_iso_context_queue() API by kernel
drivers and by userspace drivers.  In case of the former, we rely on them
to actually queue >= 1 packets this way.  In case of the latter,
drivers/firewire/core-cdev.c::ioctl_queue_iso() safely calls this for
packet_count == 1.
-- 
Stefan Richter
-=====-===-- =--= ===--
http://arcgraph.de/sr/



