From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: rawiso update & documentation
Message-ID: <20021028170718.A21887@morpheus>
References: <20021027154503.A19415@morpheus> <003701c27eac$3338a460$2b416b82@ai.sri.com>
Mime-Version: 1.0
In-Reply-To: <003701c27eac$3338a460$2b416b82@ai.sri.com>; from konolige@AI.SRI.COM on Mon, Oct 28, 2002 at 10:02:37AM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 14:08:05 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kurt Konolige <konolige@AI.SRI.COM>
Cc: linux1394-devel@lists.sourceforge.net

* Kurt Konolige (konolige@AI.SRI.COM) wrote:
> Having looked at the discussion of the new rawiso implementations, and
> without having looked at the code, I was wondering if anyone could say
> whether the video1394 functionality is present:

I have not worked with video1394 very much, but I am pretty sure
rawiso provides a superset of its capabilities.

I would be able to give a better answer if you could define what you
mean by a "frame" of video. I am used to thinking in terms of
isochronous packets. 

rawiso provides a ringbuffer of packets which are mmap'ed to user
space. The libraw1394 API is actually very simple; all you see is a
constant stream of packets. (it is "zero copy", in the sense that you
get direct access to the DMA buffer)

> Especially, I'm concerned with getting a "no-copy" interface to
> video frames, with low-cpu overhead (one frame per buffer).  The
> message about the iso loop handling 1000 packets before returning is
> a little scary...

Batching ISO packets should not be scary - it allows much better
performance than an API that would make one syscall per packet!! It is
much more efficient to batch up a few hundred packets and send them to
the driver all in one go.

I was just recording and playing back a lot of DV video today with
rawiso. CPU usage was steady at around 10% or so (Athlon 1.3GHz).

Regards,
Dan



