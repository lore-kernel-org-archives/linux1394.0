Date: Fri, 28 Sep 2012 12:51:12 +0300
From: Dan Carpenter <dan.carpenter@oracle.com>
Subject: Re: firewire: fw-ohci: Bug fixes for packet-per-buffer support
Message-ID: <20120928095112.GV13767@mwanda>
References: <20120928081747.GA31507@elgon.mountain>
	<20120928112148.4c52fc91@stein>
MIME-Version: 1.0
In-Reply-To: <20120928112148.4c52fc91@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: dcm@MIT.EDU, linux1394-devel@lists.sourceforge.net

On Fri, Sep 28, 2012 at 11:21:48AM +0200, Stefan Richter wrote:
> On Sep 28 Dan Carpenter wrote:
> > [ This is very old code ].
> > 
> > Hello David Moore,
> > 
> > The patch bcee893c6cba: "firewire: fw-ohci: Bug fixes for
> > packet-per-buffer support" from Dec 19, 2007, leads to the following
> > Smatch warning:
> > drivers/firewire/ohci.c:3308 queue_iso_packet_per_buffer()
> > 	 warn: potential divide by zero bug.
> > 
> > drivers/firewire/ohci.c
> >   3297          /*
> >   3298           * The OHCI controller puts the isochronous header and trailer in the
> >   3299           * buffer, so we need at least 8 bytes.
> >   3300           */
> >   3301          packet_count = packet->header_length / ctx->base.header_size;
> >   3302          header_size  = max(ctx->base.header_size, (size_t)8);
> >   3303  
> >   3304          /* Get header size in number of descriptors. */
> >   3305          header_z = DIV_ROUND_UP(header_size, sizeof(*d));
> >   3306          page     = payload >> PAGE_SHIFT;
> >   3307          offset   = payload & ~PAGE_MASK;
> >   3308          payload_per_buffer = packet->payload_length / packet_count;
> >                                                               ^^^^^^^^^^^^
> > Smatch thinks this comes from the user and can be zero.  (It requires
> > that the database is set up to see this warning).
> 
> This is used via firewire-core's fw_iso_context_queue() API by kernel
> drivers and by userspace drivers.  In case of the former, we rely on them
> to actually queue >= 1 packets this way.  In case of the latter,
> drivers/firewire/core-cdev.c::ioctl_queue_iso() safely calls this for
> packet_count == 1.

Ah.  I see that now in ioctl_queue_iso().

                case FW_ISO_CONTEXT_RECEIVE:
                        if (u.packet.header_length == 0 ||
                            u.packet.header_length % ctx->header_size != 0)
				return -EINVAL;

Never mind.  Sorry for the noise.

regards,
dan carpetner



