From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: libraw1394 branches
Message-ID: <20021023175209.A10547@morpheus>
References: <1035408874.13377.14.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1035408874.13377.14.camel@kino.dennedy.org>; from dan@dennedy.org on Wed, Oct 23, 2002 at 05:34:33PM -0400
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 23 14:53:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

* Dan Dennedy (dan@dennedy.org) wrote:
> BTW, I noted that Manfred Weihs modified Makefile.am to distribute
> kernel-raw1394.h upon installation. This is probably a good idea for
> apps that want to bypass libraw for some reason, and we don't have a
> better distribution mechanism at the moment. This is similar to the
> arrangement where libdv distributes the dv1394.h header. Any issues?

Are you sure this is a good idea? The whole point of libraw1394 is to
insulate applications from the kernel interface. There should be no
reason to bypass it.

Regards,
Dan



