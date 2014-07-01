Date: Tue, 1 Jul 2014 22:14:14 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [libraw1394] [PATCH] Prevent requests for previously provided
	iso tx packets
Message-ID: <20140701221414.40e96635@kant>
In-Reply-To: <20140610134057.GC8220@marvin.atrad.com.au>
References: <20140610134057.GC8220@marvin.atrad.com.au>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@just42.net>
Cc: linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sf.net

On Jun 10 Jonathan Woithe wrote:
> Hi all
> 
> This bugfix grew out of an extended investigation into a problem encountered
> by a small number of people running FFADO.  FFADO would report that the tx
> iso cycle number supplied to the iso tx callback seemingly went backwards -
> something which should not ordinarily occur.  The bug seemed to be sensitive
> to timing and in some cases would disappear when debug traces were inserted
> into either FFADO or libraw1394.  In essence, libraw1394 was requesting tx
> data for cycles which had already been requested.

Hi Jonathan,

unfortunately I didn't take the time yet to verify the issue and get the
patch on its way to release.  I am currently overcommitted to various paid
and unpaid work with associated deadlines, in treadmill-mode...

I just wanted you to know that I will eventually get back to handle this.
Also I want to state a thought about a possible cause of the issue:  Maybe
the kernel's IT DMA tasklet processes the buffers not strictly at
interrupt packet boundaries, but at random packet boundaries depending on
tasklet scheduling.  I may be off though; I never involved myself deeply
with the development and maintenance of IR and IT DMA related code.

[rest of posting quoted without further comment]

> Initial discussions can be found in the thread "Problem with RME FF800. Can
> not start jackd" on the ffado-user mailing list.  A followup investigation
> is tracked in FFADO ticket number 379
> (http://subversion.ffado.org/ticket/379) and referenced in the thread
> "Revisiting backward cycle number sequence (ticket 379)" on ffado-devel. 
> The latter mailing list thread includes a lengthy explanation of what I
> think is happening.
> 
> To summarise, the root of the problem seems to be that on certain machines
> under certain coniditions, something causes the kernel to post an iso tx
> event at a time when fewer than irq_interval packets have been transmitted. 
> Unfortunately it has not been possible to determine the underlying cause of
> this.  Whatever the cause, tests carried out with the reporter of ticket 379
> have shown that it is occurring.  As a result, the adjustment to
> libraw1394's packet_count must be done with reference to the number of
> packets reported as transmitted by the kernel instead of simply assuming
> that irq_interval packets have been sent.
> 
> A patch implementing this fix is at the end of this post.  This fixes the
> problem when the newer ABI is in use, which provides tx packet timestamps
> (and thus an indication of the number of packets actually transmitted) to
> userspace.  It does not address the problem when the older ABI is used, but
> given the nature of the problem I don't think it's possible to fix it
> without access to the timestamps (or at least without some way to determine
> the number of packets really transmitted).
> 
> Testing by "juanramon" (see ticket 379) has demonstrated that it fixes the
> "backward cycle number" problem on his machine.
> 
> It would be good if the logic behind this patch and the patch itself could
> be reviewed, and integrated into libraw1394 if found to be correct.
> 
> Thanks to Andreas Hehn and "juanramon" for their invaluable help in tracking
> this down.
> 
> Signed-off-by: Jonathan Woithe <jwoithe@just42.net>
> 
> Regards
>   jonathan
> 
> --- a/libraw1394/src/fw-iso.c	2012-06-28 05:40:19.000000000 +0930
> +++ b/libraw1394/src/fw-iso.c	2014-06-01 22:21:47.857534304 +0930
> @@ -322,10 +322,9 @@
>  	{
>  		int cycle;
>  
> -		fwhandle->iso.packet_count -= fwhandle->iso.irq_interval;
> -
>  		/* Check whether the ABI version provides iso tx timestamps. */
>  		if (interrupt->header_length) {
> +			fwhandle->iso.packet_count -= interrupt->header_length/4;
>  			/*
>  			 * Take the cycle of the last packet transmitted, add
>  			 * the number of packets currently queued, plus one, and
> @@ -335,6 +334,7 @@
>  			cycle = be32_to_cpu(interrupt->header[interrupt->header_length/4 - 1]);
>  			cycle &= 0x1fff;
>  		} else {
> +			fwhandle->iso.packet_count -= fwhandle->iso.irq_interval;
>  			/*
>  			 * Bogusly faking it again.  Assume that the last packet
>  			 * transmitted was transmitted on interrupt->cycle.
>  



-- 
Stefan Richter
-=====-====- -=== ----=
http://arcgraph.de/sr/



