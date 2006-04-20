Message-ID: <4447FDD2.70806@gmx.net>
From: Jens Maurer <Jens.Maurer@gmx.net>
MIME-Version: 1.0
Subject: Re: [patch] replace modulo operation by branch in libraw1394
References: <4447D45A.90808@joow.be> <4447EC8F.1010003@s5r6.in-berlin.de>
In-Reply-To: <4447EC8F.1010003@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 20 14:36:02 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Pieter Palmers <pieterp@joow.be>, Dan Dennedy <dan@dennedy.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Stefan Richter wrote:
> How about a helper like this?
> 
> /* more efficient than "i = (i + 1) % w" */
> #define INCR_AND_WRAP(i, w) do {(i)++; if ((i) >= (w)) (i) = 0;} while (0)

I would rather suggest an inline function.  Macros that evaluate
their arguments more than once are surprising.

Further, at least my gcc 4.0 sometimes has difficulties finding out
that the access to handle->next_packet in the "if" is actually to
the same variable than the increment in code like this, thus no
further memory access is necessary:

		handle->next_packet++;
		if(handle->next_packet >= stat->config.buf_packets)
			handle->next_packet=0;

We strive to get a "cmov" (conditional move, support in PPro and
later) employed here, thus we avoid any machine-level branches
completely.

> BTW, the Linux kernel sources have also the macro "unlikely()" to aid in 
> branch prediction.

We should carefully check the assembly output whether it
precludes the use of "cmov" instructions.

Jens Maurer




