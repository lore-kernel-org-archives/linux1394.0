Subject: RE: raw1394 recv minimal example ?
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <1170490150.19711.3.camel@PISCES.MIT.EDU>
References: <20070202183848640.00000003564@rodal>
	<1170490150.19711.3.camel@PISCES.MIT.EDU>
Date: Sat, 03 Feb 2007 18:15:46 -0500
Message-Id: <1170544546.3729.0.camel@aries.csail.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Nicolas Turro <Nicolas.Turro@inrialpes.fr>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Robert Hailey <robert@cmediacorp.com>, "linux1394-user@lists.sourceforge.net" <linux1394-user@lists.sourceforge.net>

Actually, you probably don't want to try this patch yet -- it's crashing
my kernel.  I'll let you know when I have a better one.

Thanks,

David

On Sat, 2007-02-03 at 03:09 -0500, David Moore wrote:
> Nicolas,
> 
> I found some bugs in video1394 that may be the cause of your black
> screen problems with libdc1394.  Could you try the attached kernel
> patch?  I generated the patch against 2.6.19 but it should apply cleanly
> to any recent kernel since video1394 does not get changed much anymore.
> 
> If this patch solves the problem for you, I would love to hear about it.
> 
> Thanks,
> 
> David
> 
> On Fri, 2007-02-02 at 18:38 +0100, Nicolas Turro wrote:
> > In fact we have a bunch of software based on top of dc1394. Unfortunately, we recently upgraded to 64 bits Xeons, and a 64 bit distro, and since then, our software doesn't work anymore (giving us black images). Coriander2 gives the same results, and the examples in libdc1394 also give black images.
> > On the same setup, coriander-1 with raw1394 instead video1394 for capture works perfectly. 
> > So i was wondering if the dma implementation in dc1394 may be buggy on 64bits.. i looked a bit at the code, found some suspicious lines, but nothing that would resolve my problem.
> > I also read that libraw1394 was also able to do the board-> memory transfer via DMA, which was the reason we used dc1394 at first, so i decided to give it a try, and here we go.
> > 
> > Nicolas
> 
> 
> --- linux-2.6.19.x86_64/drivers/ieee1394/video1394.c.orig	2007-02-03 01:38:09.000000000 -0500
> +++ linux-2.6.19.x86_64/drivers/ieee1394/video1394.c	2007-02-03 02:43:35.000000000 -0500
> @@ -489,6 +489,8 @@
>  			reset_ir_status(d, i);
>  			d->buffer_status[d->buffer_prg_assignment[i]] = VIDEO1394_BUFFER_READY;
>  			do_gettimeofday(&d->buffer_time[d->buffer_prg_assignment[i]]);
> +			dma_region_sync_for_cpu (&d->dma,
> +				d->buffer_prg_assignment[i] * d->buf_size, d->buf_size);
>  		}
>  	}
>  
> @@ -1094,6 +1096,8 @@
>  			DBGMSG(ohci->host->id, "Starting iso transmit DMA ctx=%d",
>  			       d->ctx);
>  			put_timestamp(ohci, d, d->last_buffer);
> +			dma_region_sync_for_device (&d->dma, v.buffer * d->buf_size,
> +				d->buf_size);
>  
>  			/* Tell the controller where the first program is */
>  			reg_write(ohci, d->cmdPtr,
> @@ -1109,6 +1113,9 @@
>  				      "Waking up iso transmit dma ctx=%d",
>  				      d->ctx);
>  				put_timestamp(ohci, d, d->last_buffer);
> +				dma_region_sync_for_device (&d->dma, v.buffer * d->buf_size,
> +					d->buf_size);
> +
>  				reg_write(ohci, d->ctrlSet, 0x1000);
>  			}
>  		}
> 
> 
> 
> -------------------------------------------------------------------------
> Using Tomcat but need to do more? Need to support web services, security?
> Get stuff done quickly with pre-integrated technology to make your job easier.
> Download IBM WebSphere Application Server v.1.0.1 based on Apache Geronimo
> http://sel.as-us.falkag.net/sel?cmd=lnk&kid=120709&bid=263057&dat=121642
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel




