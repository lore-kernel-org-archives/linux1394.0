From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: rawiso 2.4 backport / ioctl stuff
Message-ID: <20030311185836.A6704@morpheus>
References: <20030311180923.C6441@morpheus> <NDBBLGIKBJENLAMOLFHGKEOJBKAB.mknecht@controlnet.com>
Mime-Version: 1.0
In-Reply-To: <NDBBLGIKBJENLAMOLFHGKEOJBKAB.mknecht@controlnet.com>; from mknecht@controlnet.com on Tue, Mar 11, 2003 at 03:43:21PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 11 15:59:15 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Bob Ham <rah@bash.sh>, Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

* Mark Knecht (mknecht@controlnet.com) wrote:
>    You could even send (256,0,0,0,0,0,0,0,........256,0,0,0,0,0,0,0...) as
> Steve suggests.

It's a good idea, but I'm not sure such an uneven distribution would
work. It might underflow the buffer on the receiver's end. It depends
on how big a buffer the receiving device has. (from my experience with
MPEG-2, receivers are *not* very tolerant of uneven packet
distributions). Check the AMDTP spec; the MPEG spec mandates minimum
buffer sizes...

>    In my mind, none of this need be handled directly by you. I think
> it should really have the underlying 61883 handle how it goes across
> the bus, and then just let it tell you when the next block of Jack
> stuff is needed or has arrived. that would be my preference.

That's my preference also. The difficulty is that Jack wants to work
atomically on a fixed-size block of samples. ("Next 256 samples.. GO!
Next 256 samples.. GO!", etc...). With 61883 we can't tell in advance
how many samples we will need to produce or consume. So the Jack
interface will need to keep its own little buffer to smooth things out.

Synchronization is always going to be an issue in a system with more
than two components. I've been lucky to avoid anything more complex
than simple DV/MPEG reception or transmission.

I have a feeling 1394 isn't really intended for high-end professional
use, given all the sync issues. For pro audio you really want an
interface that is locked precisely to the sampling rate, and for pro
video you want a bus locked to the frame rate. 1394 is more for
"streaming" content that has already been recorded, as opposed to
active production. I don't think you'll see professional production
systems based on 1394 in either the audio or video industries. (but
maybe I'll eat those words sometime :)...

Regards,
Dan



