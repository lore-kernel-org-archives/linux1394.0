Subject: Re: [libiec61883] amdtp receive using the rawiso API
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20041207142908.10070e60.hvilleneuve@cvds.com>
References: <20041205232033.748587fa.hugo@hugovil.com>
	 <22310.64.6.108.100.1102370548.squirrel@www.dennedy.org>
	 <20041206230837.60b638fd.hugo@hugovil.com>
	 <1102394426.6743.40.camel@kino.dennedy.org>
	 <20041207113832.6e4ec197.hvilleneuve@cvds.com>
	 <20041207142908.10070e60.hvilleneuve@cvds.com>
Message-Id: <1102476725.19877.23.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec  7 19:39:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hugo Villeneuve <hvilleneuve@cvds.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Tue, 2004-12-07 at 14:29 -0500, Hugo Villeneuve wrote:
> 	I now have a working device. The isochronous packets it sends are
> valid, confirmed with the iso packets analyzer. I have put traces at
> the start and end of the amdtp receive handler inside libiec61883.
> This is what I got:
> 
> libiec61883: amdtp_recv_handler() entry
> libiec61883: CIP headers valids.
> libiec61883: amdtp_recv_handler() exit (result=0)
> 
> 	It seems that the handler is never called a second time, even though
> the return value is OK and isochronous packets are still sent by the
> device without errors. Any idea what can cause the handle to not be
> called again?

Not calling raw1394_loop_iterate.
Other than that, no. What kernel or ieee1394 version?

I just did testing between 2 computers and made another commit to
subversion. I did not experience your problem (kernel
2.6.9-with-linux1394-svn on one machine and kernel 2.6.8 on the other).
However, my changes include an amdtp test program modelled on my dv and
mpeg2 test programs. IOW, both send and receive operations with
connection management when a target node is designated. Also, it uses
non-blocking IO, signal handling, and operates on stdio or files.

While testing, I was only getting one channel on the receiving side with
the other channel being silent. I needed to solve this puzzle to ensure
a sane test. I discovered that the lib's receive handler was not
shifting the bytes from MBLA back to linear PCM format; it was this way
before my mods IIRC. The transmit handler does the opposite conversion
for the user (limited to 16bit at the moment). It is not proper
interface design to have mismatched data formats like that. So, I
changed the receive handler to supply plain old 16bit PCM, and it is
working great now (I test with ffmpeg and ffplay)! Please consider how
this change affects your program, and of course, feedback is welcome.





