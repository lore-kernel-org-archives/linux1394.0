Subject: Re: libraw1394 branches
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20021023175209.A10547@morpheus>
References: <1035408874.13377.14.camel@kino.dennedy.org> 
	<20021023175209.A10547@morpheus>
Message-Id: <1035410883.13377.27.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 23 15:15:03 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2002-10-23 at 17:52, Dan Maas wrote:
> * Dan Dennedy (dan@dennedy.org) wrote:
> > BTW, I noted that Manfred Weihs modified Makefile.am to distribute
> > kernel-raw1394.h upon installation. This is probably a good idea for
> > apps that want to bypass libraw for some reason, and we don't have a
> > better distribution mechanism at the moment. This is similar to the
> > arrangement where libdv distributes the dv1394.h header. Any issues?
> 
> Are you sure this is a good idea? The whole point of libraw1394 is to
> insulate applications from the kernel interface. There should be no
> reason to bypass it.
> 
Well, yes, that is the point of libraw, but programmers differ and some
prefer to operate at lower level APIs and others at higher levels. I
myself definitely prefer the libraw interface. Do we want to
specifically discourage use of the the IOCTL interface or, rather, be
flexible? I brought it up for discussion because I thought there would
be different opinions...





