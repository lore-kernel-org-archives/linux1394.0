From: Gerd Knorr <kraxel@bytesex.org>
Subject: Re: Best way to iso receive in kernel space?
Message-ID: <slrnarcrrl.hr4.kraxel@bytesex.org>
References: <20021022145345.B8137@morpheus> <3DB5B0E2.9080302@softwarekombinat.de> <3DB613D4.8020900@maasdigital.com> <3DB65BEC.4030106@softwarekombinat.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 23 03:16:04 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> > I'm not sure it would be a good idea to use the rawiso ringbuffer 
> > directly as the v4l2 ringbuffer. When DV is received you have to strip 
> > out isochronous headers and empty packets, and when transmitting DV you 
> > must packetize the data correctly. It would be best if these operations 
> > were hidden from high-level programs; they should use a simple 
> > frame-based interface like dv1394.
>  
>  You are right, I forgot the headers and I have to track field
>  boundaries, too.  The V4L2 interface is frame (or field) - based.
>  There are quite a lot of different frame formats a driver may choose
>  to deliver ( interlaced, top/buttom fields only, fields alternating,
>  ... ) and even more color encodings (YUVU, Y2P1, ..., RGBxx, ... ).

s/color encodings/data formats/.

It isn't just different color encodings, it is also possible to put
compressed data in there (used by zoran drivers for example, which put
MJPEG-compressed frames into v4l2 buffers).  The same approach should
work for DV, i.e. deliver one DV frame per v4l2 buffer.

>  A simple "extract fields from iso-buffers and copy them into
>  v4l-buffers" - approach suffice, I guess.

That should work, yes.

  Gerd

-- 
You can't please everybody.  And usually if you _try_ to please
everybody, the end result is one big mess.
				-- Linus Torvalds, 2002-04-20



