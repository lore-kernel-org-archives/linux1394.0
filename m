Message-ID: <4447EC8F.1010003@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] replace modulo operation by branch in libraw1394
References: <4447D45A.90808@joow.be>
In-Reply-To: <4447D45A.90808@joow.be>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 20 13:20:09 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Dan Dennedy <dan@dennedy.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Pieter Palmers wrote:
...
> --- src/iso.c	(revision 165)
> +++ src/iso.c	(working copy)
> @@ -328,9 +328,16 @@
>  		
>  		/* advance packet cursors and cycle counter */
>  		stat->n_packets--;
> -		handle->next_packet = (handle->next_packet + 1) % stat->config.buf_packets;
...
> +		handle->next_packet++;
> +		if(handle->next_packet >= stat->config.buf_packets)
> +			handle->next_packet=0;
...
(four times)

How about a helper like this?

/* more efficient than "i = (i + 1) % w" */
#define INCR_AND_WRAP(i, w) do {(i)++; if ((i) >= (w)) (i) = 0;} while (0)

BTW, the Linux kernel sources have also the macro "unlikely()" to aid in 
branch prediction. I don't know if this macro can be introduced into 
libraw1394 without much code overhead. It is compiler dependend.
-- 
Stefan Richter
-=====-=-==- -=-- =-=--
http://arcgraph.de/sr/



