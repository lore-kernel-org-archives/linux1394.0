From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: libraw1394 branches
Message-ID: <20021023183024.A10580@morpheus>
References: <1035408874.13377.14.camel@kino.dennedy.org> <20021023175209.A10547@morpheus> <1035410883.13377.27.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1035410883.13377.27.camel@kino.dennedy.org>; from dan@dennedy.org on Wed, Oct 23, 2002 at 06:08:03PM -0400
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 23 15:31:05 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

* Dan Dennedy (dan@dennedy.org) wrote:
> Well, yes, that is the point of libraw, but programmers differ and some
> prefer to operate at lower level APIs and others at higher levels. I
> myself definitely prefer the libraw interface. Do we want to
> specifically discourage use of the the IOCTL interface or, rather, be
> flexible? I brought it up for discussion because I thought there would
> be different opinions...

I would prefer if direct usage of the IOCTL interface were
discouraged. libraw1394 provide sa layer of indirection that allows us
to make changes in the kernel interface without breaking user-space
programs.

e.g. if we add kiobuf-based zero-copy read/write to the ISO interface,
the kernel API will certainly change, but libraw1394 will stay
compatible.

It's the same idea as glibc's syscall wrappers. Nobody makes direct
int 0x80 syscalls in Linux programs, they all go through glibc (or
another libc). This allows the kernel some freedom to change without
breaking compiled software.

If someone expresses a desire to bypass libraw1394 and talk to the
kernel directly, then we need to figure out why libraw1394 is not
suitable for them and fix it.

Regards,
Dan



