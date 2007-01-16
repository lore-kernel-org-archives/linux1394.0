Subject: Re: allocation failed: out of vmalloc space error treating and
	VIDEO1394 IOC LISTEN CHANNEL ioctl failed problem
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <59ad55d30701151343r6f964475tae799185f05aa579@mail.gmail.com>
References: <mailman.59.1168027378.1221.libdc1394-devel@lists.sourceforge.net>
	<200701100023.39964.theSeinfeld@users.sourceforge.net>
	<tkrat.c0a43c7c901c438c@s5r6.in-berlin.de>
	<1168802934.3123.1062.camel@laptopd505.fenrus.org>
	<45ABC1A2.90109@tmr.com>
	<1168885223.3122.304.camel@laptopd505.fenrus.org>
	<1168890881.10136.29.camel@pisces.mit.edu>
	<59ad55d30701151306q492e07aep9c640afd7b6c442f@mail.gmail.com>
	<1168896257.3122.577.camel@laptopd505.fenrus.org>
	<59ad55d30701151343r6f964475tae799185f05aa579@mail.gmail.com>
Date: Tue, 16 Jan 2007 00:21:33 -0500
Message-Id: <1168924893.10136.52.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: theSeinfeld@users.sourceforge.net, libdc1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net, Bill Davidsen <davidsen@tmr.com>, Arjan van de Ven <arjan@infradead.org>

On Mon, 2007-01-15 at 16:43 -0500, Kristian H=F8gsberg wrote:
> On 1/15/07, Arjan van de Ven <arjan@infradead.org> wrote:
> > again the best way is for you to provide an mmap method... you can then
> > fill in the pages and keep that in some sort of array; this is for
> > example also what the DRI/DRM layer does for textures etc...
>=20
> That sounds a lot like what I have now (mmap method, array of pages)
> so I'll just stick with that.

It sounds like the distinction Arjan is getting at is that the buffer
should exist in the process's virtual address space instead of the
kernel's virtual address space so that we have plenty of space available
to us.

Thus, we should use get_user_pages() instead of vmalloc().  I think
get_user_pages() will also automatically pin the memory.  And we'll also
need to call get_user_pages() from a custom mmap() handler so that we
know what process virtual address to assign to the region.

Is that right Arjan?

Thanks,

David




