Message-ID: <434D51EC.7070806@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] fix wrong timestamps in video1394
References: <1129086440.2429.23.camel@spiff>
In-Reply-To: <1129086440.2429.23.camel@spiff>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 12 11:13:35 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux 1394 development list <linux1394-devel@lists.sourceforge.net>, libdc1394 development list <libdc1394-devel@lists.sourceforge.net>
Cc: Damien Douxchamps <ddouxcha@is.naist.jp>

Damien Douxchamps wrote:
> The following patch fixes a problem that appeared in 2.6.12: the
> timestamps attached to each image buffer were periodically wrong.
[...]

I can't comment on the technical aspects, but here are some formal nitpicks.

> -/* Markus Tavenrath <speedygoo@speedygoo.de> :
> -   - fixed checks for valid buffer-numbers in video1394_icotl
> -   - changed the ways the dma prg's are used, now it's possible to use
> -     even a single dma buffer
> + * Markus Tavenrath <speedygoo@speedygoo.de> :
> + * - fixed checks for valid buffer-numbers in video1394_icotl
> + * - changed the ways the dma prg's are used, now it's possible to use
> + *   even a single dma buffer
> + *
> + * Damien Douxchamps <ddouxchamps@users.sourceforge.net>, Johann Schoonees and
> + * David Penman:
> + *  - fixed wrong timestamps bug introduced during the last change.
> + *
>  */
[...]

There should be only copyright information and a general description of 
the file at this place. Changelogs and credits are kept in the SCM's 
histories.

> +			//printk("Got timestamp %d.%.06d\n",(int)d->buffer_time[d->buffer_prg_assignment[i]].tv_sec,(int)d->buffer_time[d->buffer_prg_assignment[i]].tv_usec);
[...]

Always use /* */ instead of //. Furthermore, if the printk is not needed 
anymore, remove it. If you think it should stay, consider to use DBGMSG 
which is defined at the top of video1394.c.

> -//		printk("Buffer %d time %d\n", v.buffer, (d->buffer_time[v.buffer]).tv_usec);
> +		//printk("Set buffer %d time to %d.%.06d\n", v.buffer, (int)(d->buffer_time[v.buffer]).tv_sec, (int)(d->buffer_time[v.buffer]).tv_usec);
[...]

This too.
-- 
Stefan Richter
-=====-=-=-= =-=- -==--
http://arcgraph.de/sr/



