From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: rawiso update & documentation
Message-ID: <20021026152431.A16615@morpheus>
References: <20021025233437.A15431@morpheus> <3DBADF52.2040609@ict.tuwien.ac.at> <20021026144542.A16521@morpheus>
Mime-Version: 1.0
In-Reply-To: <20021026144542.A16521@morpheus>; from dmaas@maasdigital.com on Sat, Oct 26, 2002 at 02:45:42PM -0400
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 26 12:25:04 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: linux1394-devel@lists.sourceforge.net

* Dan Maas (dmaas@maasdigital.com) wrote:
> If you can find a way to use the existing API let me know... Keep in
> mind the underlying implementation of rawiso is *very* different.

Just had an idea - what if I implemented the old ISO API in terms of
the new API, and offer both? I think this is possible.

My intention was never to get rid of the old API; of course we need to
keep it for backwards compatibility. In rawiso the old API still
exists, side-by-side with the new code.

I could shoehorn all the new functionality in the old API, but the
more I think about it the more I dislike the idea. The new API makes
it easy to write a correctly-functioning isochronous application. I
have carefully structured the API to encourage good practices. There
are too many opportunities for making mistakes with the old API. (not
checking for buffer overflows, not getting the cycle number correct,
etc...).

Anyway, none of this affects the kernel-level stuff, only
libraw1394. I will get the kernel code ready to merge.

It occurred to me that we might be able to eliminate a ton of kernel
code by switching dv1394 and video1394 to use the new hpsb_iso
interface (the kernel-level counterpart of rawiso). I'll look into
this as an option later.

Regards,
Dan



