Subject: Re: [PATCH] fix wrong timestamps in video1394
From: Damien Douxchamps <ddouxcha@is.naist.jp>
In-Reply-To: <434D51EC.7070806@s5r6.in-berlin.de>
References: <1129086440.2429.23.camel@spiff>
	 <434D51EC.7070806@s5r6.in-berlin.de>
Content-Type: multipart/mixed; boundary="=-NOIRtySjSuXn5uenW3vi"
Message-Id: <1129163132.2432.8.camel@spiff>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 12 17:28:50 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux 1394 development list <linux1394-devel@lists.sourceforge.net>
Cc: libdc1394 development list <libdc1394-devel@lists.sourceforge.net>

--=-NOIRtySjSuXn5uenW3vi
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hello Stephan,

On Wed, 2005-10-12 at 20:11 +0200, Stefan Richter wrote:
> Damien Douxchamps wrote:
> > The following patch fixes a problem that appeared in 2.6.12: the
> > timestamps attached to each image buffer were periodically wrong.
> [...]
> 
> I can't comment on the technical aspects, but here are some formal nitpicks.

First thanks for your comments: as you can see I'm not used to dig into
the kernel ;-)

> > -/* Markus Tavenrath <speedygoo@speedygoo.de> :
> > -   - fixed checks for valid buffer-numbers in video1394_icotl
> > -   - changed the ways the dma prg's are used, now it's possible to use
> > -     even a single dma buffer
> > + * Markus Tavenrath <speedygoo@speedygoo.de> :
> > + * - fixed checks for valid buffer-numbers in video1394_icotl
> > + * - changed the ways the dma prg's are used, now it's possible to use
> > + *   even a single dma buffer
> > + *
> > + * Damien Douxchamps <ddouxchamps@users.sourceforge.net>, Johann Schoonees and
> > + * David Penman:
> > + *  - fixed wrong timestamps bug introduced during the last change.
> > + *
> >  */
> [...]
> 
> There should be only copyright information and a general description of 
> the file at this place. Changelogs and credits are kept in the SCM's 
> histories.

OK. I was continuing the style of the previous version but since it's
deprecated I remove the credits. 

> > +			//printk("Got timestamp %d.%.06d\n",(int)d->buffer_time[d->buffer_prg_assignment[i]].tv_sec,(int)d->buffer_time[d->buffer_prg_assignment[i]].tv_usec);
> [...]
> 
> Always use /* */ instead of //. Furthermore, if the printk is not needed 
> anymore, remove it. If you think it should stay, consider to use DBGMSG 
> which is defined at the top of video1394.c.
> 
> > -//		printk("Buffer %d time %d\n", v.buffer, (d->buffer_time[v.buffer]).tv_usec);
> > +		//printk("Set buffer %d time to %d.%.06d\n", v.buffer, (int)(d->buffer_time[v.buffer]).tv_sec, (int)(d->buffer_time[v.buffer]).tv_usec);
> [...]
> 
> This too.

I will remove these comments then.

A new version of the patch is attached. I fixed another "//" comment in
the process.

Damien

-- 
  _    Damien 'Takahara' Douxchamps, PhD
 ('-   Post-doctoral investigator
 //\   Image Processing Group, NAIST
 V_/_  http://chihara.aist-nara.ac.jp/


--=-NOIRtySjSuXn5uenW3vi
Content-Disposition: attachment; filename=video1394_timestamps-2.patch
Content-Type: text/x-patch; name=video1394_timestamps-2.patch; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

diff -u ieee1394-old/video1394.c ieee1394/video1394.c
--- ieee1394-old/video1394.c	2005-10-11 03:54:29.000000000 +0900
+++ ieee1394/video1394.c	2005-10-13 09:24:28.000000000 +0900
@@ -19,12 +19,6 @@
  *
  * NOTES:
  *
- * jds -- add private data to file to keep track of iso contexts associated
- * with each open -- so release won't kill all iso transfers.
- * 
- * Damien Douxchamps: Fix failure when the number of DMA pages per frame is
- * one.
- * 
  * ioctl return codes:
  * EFAULT is only for invalid address for the argp
  * EINVAL for out of range values
@@ -34,12 +28,6 @@
  * ENOTTY for unsupported ioctl request
  *
  */
-
-/* Markus Tavenrath <speedygoo@speedygoo.de> :
-   - fixed checks for valid buffer-numbers in video1394_icotl
-   - changed the ways the dma prg's are used, now it's possible to use
-     even a single dma buffer
-*/
 #include <linux/config.h>
 #include <linux/kernel.h>
 #include <linux/list.h>
@@ -539,7 +527,7 @@
 		if (d->ir_prg[i][d->nb_cmd-1].status & cpu_to_le32(0xFFFF0000)) {
 			reset_ir_status(d, i);
 			d->buffer_status[d->buffer_prg_assignment[i]] = VIDEO1394_BUFFER_READY;
-			do_gettimeofday(&d->buffer_time[i]);
+			do_gettimeofday(&d->buffer_time[d->buffer_prg_assignment[i]]);
 		}
 	}
 
@@ -1046,7 +1034,6 @@
 
 		/* set time of buffer */
 		v.filltime = d->buffer_time[v.buffer];
-//		printk("Buffer %d time %d\n", v.buffer, (d->buffer_time[v.buffer]).tv_usec);
 
 		/*
 		 * Look ahead to see how many more buffers have been received
@@ -1104,7 +1091,7 @@
 
 		spin_lock_irqsave(&d->lock,flags);
 
-		// last_buffer is last_prg
+		/* last_buffer is last_prg */
 		next_prg = (d->last_buffer + 1) % d->num_desc;
 		if (d->buffer_status[v.buffer]!=VIDEO1394_BUFFER_FREE) {
 			PRINT(KERN_ERR, ohci->host->id,

--=-NOIRtySjSuXn5uenW3vi--




