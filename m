Subject: Re: polling file operation in video1394
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <44CFC328.1010404@ai.sri.com>
References: <1154325014.3914.36.camel@pisces.mit.edu>
	<44CFB76B.1040407@s5r6.in-berlin.de>  <44CFC328.1010404@ai.sri.com>
Date: Tue, 01 Aug 2006 18:13:27 -0400
Message-Id: <1154470407.4730.26.camel@virgo.csail.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kurt Konolige <konolige@AI.SRI.COM>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Yes, I'm aware of LISTEN_POLL_BUFFER.  It is not adequate because it
does not allow a process to wait on multiple file descriptors using the
select() or poll() functions.  In other words, there is no way to write
a single-threaded application that can sleep on more than one source of
events.

By the way, is there an active maintainer of video1394?  MAINTAINERS
doesn't list one.

-David

On Tue, 2006-08-01 at 14:10 -0700, Kurt Konolige wrote:
> I added the LISTEN_POLL_BUFFER ioctl a long time ago to do polling on 
> buffers.  It may not have the same functionality as David's patch, but 
> he should at least look at it.
> 
> Cheers --Kurt
> 
> Stefan Richter wrote:
> > David Moore wrote on 2006-07-31:
> >> The video1394 module has a conspicuous omission:  It does not support
> >> the poll file operation to tell you when a new buffer is available for
> >> reading.  I would very much like to be able to do that so I can
> >> integrate frame grabbing into a single-threaded event loop (such as gtk)
> >> without a lot of hassle.
> > 
> > Could the VIDEO1394_IOC_LISTEN_POLL_BUFFER ioctl do the same? (I'm 
> > clueless, therefore I ask.)
> > 
> >> Attached is a short patch that adds the
> >> support.  It applies against 2.6.17.  Is this the correct place to send
> >> such a patch?
> > 
> > Yes.
> > 
> >> Let me know if there are any questions or concerns.
> > 
> > If the patch works for you and the legal requirements in 
> > linux/Documentation/SubmittingPatches part "11) Sign your work" apply, 
> > please add a Signed-off-by line.
> > 
> >> Regards,
> >>
> >> David
> >>
> >> --- video1394.c.orig	2006-07-31 00:28:25.000000000 -0400
> >> +++ video1394.c	2006-07-31 00:56:54.000000000 -0400
> >> @@ -1190,6 +1190,34 @@
> >>  	return res;
> >>  }
> >>  
> >> +static unsigned int video1394_poll(struct file *file, poll_table *pt)
> >> +{
> >> +	struct file_ctx *ctx = file->private_data;
> >> +	unsigned int mask = 0;
> >> +	unsigned long flags;
> >> +	struct dma_iso_ctx *d;
> >> +	int i;
> >> +
> >> +	if (ctx->current_ctx == NULL) {
> >> +		PRINT(KERN_ERR, ctx->ohci->host->id, "Current iso context not set");
> >> +		return POLLERR;
> >> +	}
> >> +	d = ctx->current_ctx;
> > 
> > Could also be written as
> > 	d = ctx->current_ctx;
> > 	if (d == NULL) {
> > to save one dereference. Although I am not sure if compiler isn't 
> > already that smart by itself.
> > 
> > Lines should be wrapped after 80 columns, i.e.
> > 		PRINT(KERN_ERR, ctx->ohci->host->id,
> > 		      "Current iso context not set");
> > (The 1394 drivers still feature a lot of code which does not follow this 
> > rule, but new code should be clean. We occasionally adjust old code too.)
> > 
> >> +
> >> +	poll_wait(file, &d->waitq, pt);
> >> +
> >> +	spin_lock_irqsave(&d->lock, flags);
> >> +	for (i = 0; i < d->num_desc; i++) {
> >> +		if (d->buffer_status[i] == VIDEO1394_BUFFER_READY) {
> >> +			mask |= POLLIN | POLLRDNORM;
> >> +			break;
> >> +		}
> >> +	}
> >> +	spin_unlock_irqrestore(&d->lock, flags);
> >> +
> >> +	return mask;
> >> +}
> >> +
> >>  static int video1394_open(struct inode *inode, struct file *file)
> >>  {
> >>  	int i = ieee1394_file_to_instance(file);
> >> @@ -1258,6 +1286,7 @@
> >>  #ifdef CONFIG_COMPAT
> >>  	.compat_ioctl = video1394_compat_ioctl,
> >>  #endif
> >> +	.poll =		video1394_poll,
> >>  	.mmap =		video1394_mmap,
> >>  	.open =		video1394_open,
> >>  	.release =	video1394_release
> > 
> > I think you need mutual exclusion between video1394_poll and 
> > video1394_release, if not more. Currently, video1394 uses the Big Kernel 
> > Lock, i.e. lock_kernel() / unlock_kernel(), as top-level mutex in 
> > video1394_ioctl, video1394_mmap, and video1394_release. Note that the 
> > necessity to sleep in video1394_poll, i.e. by way of poll_wait, could 
> > make locking difficult to do properly. Or at least this is what I can 
> > see based on my nearly nonexisting knowledge of video1394. I never even 
> > use video1394 myself.
> > 
> > Side note: dv1394 has a single occurrence of lock_kernel() too which may 
> > or may not just be a bad copy from video1394. On the other hand, 
> > video1394 and dv1394 interact closely with ohci1394 which may make 
> > finer-grained locking difficult.
> 
> -------------------------------------------------------------------------
> Take Surveys. Earn Cash. Influence the Future of IT
> Join SourceForge.net's Techsay panel and you'll get the chance to share your
> opinions on IT & business topics through brief surveys -- and earn cash
> http://www.techsay.com/default.php?page=join.php&p=sourceforge&CID=DEVDEV
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel




