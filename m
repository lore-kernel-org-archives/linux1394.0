From: Hugo Villeneuve <hugo@hugovil.com>
Subject: Re: [libiec61883] amdtp receive using the rawiso API
In-reply-to: <1102476725.19877.23.camel@kino.dennedy.org>
Message-id: <20041208012736.02bfd1bc.hugo@hugovil.com>
MIME-version: 1.0
References: <20041205232033.748587fa.hugo@hugovil.com>
 <22310.64.6.108.100.1102370548.squirrel@www.dennedy.org>
 <20041206230837.60b638fd.hugo@hugovil.com>
 <1102394426.6743.40.camel@kino.dennedy.org>
 <20041207113832.6e4ec197.hvilleneuve@cvds.com>
 <20041207142908.10070e60.hvilleneuve@cvds.com>
 <1102476725.19877.23.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec  7 22:30:03 2004
Content-type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 07 Dec 2004 22:32:05 -0500
Dan Dennedy <dan@dennedy.org> wrote:
> Not calling raw1394_loop_iterate.
> Other than that, no. What kernel or ieee1394 version?

Thanks for the hint, while checking if I correctly called raw1394_loop_iterate(), I saw that I was still calling raw1394_start_iso_rcv() just a few moments after I had called iec61883_amdtp_recv_start(), and this is why the handler in libiec61883 was called only once. It now seems to be working good now.

> I just did testing between 2 computers and made another commit to
> subversion. I did not experience your problem (kernel
> 2.6.9-with-linux1394-svn on one machine and kernel 2.6.8 on the other).
> However, my changes include an amdtp test program modelled on my dv and
> mpeg2 test programs. IOW, both send and receive operations with
> connection management when a target node is designated. Also, it uses
> non-blocking IO, signal handling, and operates on stdio or files.
> 
> While testing, I was only getting one channel on the receiving side with
> the other channel being silent. I needed to solve this puzzle to ensure
> a sane test. I discovered that the lib's receive handler was not
> shifting the bytes from MBLA back to linear PCM format; it was this way
> before my mods IIRC. The transmit handler does the opposite conversion
> for the user (limited to 16bit at the moment). It is not proper
> interface design to have mismatched data formats like that. So, I
> changed the receive handler to supply plain old 16bit PCM, and it is
> working great now (I test with ffmpeg and ffplay)! Please consider how
> this change affects your program, and of course, feedback is welcome.

Before your mods, I wrote the rx handler so that it would only strip the AM824 label from the 32-bits MBLA value, giving a 24-bits sample, but still transmitting that stripped 32-bits value to the user handler. I did that because I needed to record 24-bits samples, not 16-bits.

There should be a size (16, 20 or 24-bits) argument specified in the amdtp_recv_init() function. After that, we must decide on how we pass samples back to user handler: do we always use 32-bits, and only clear unused bits, or maybe we use two different user handlers callbacks functions types, one receiving a int16_t (for 16-bits PCM) buffer, and the other a int32_t buffer (for 20 and 24-bits PCM). Or maybe another method?

	Hugo.


------------------
 Hugo Villeneuve

 hugo@hugovil.com
 www.hugovil.com
------------------
-- 
------------------
 Hugo Villeneuve

 hugo@hugovil.com
 www.hugovil.com
------------------



