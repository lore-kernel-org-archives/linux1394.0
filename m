From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Help with Nightly Tarballs
Message-ID: <20030201162156.A22390@morpheus>
References: <1044127733.4688.10.camel@Godzilla>
Mime-Version: 1.0
In-Reply-To: <1044127733.4688.10.camel@Godzilla>; from markknecht@attbi.com on Sat, Feb 01, 2003 at 11:28:52AM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb  1 13:23:56 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <markknecht@attbi.com>
Cc: Linux-1394-Users <linux1394-user@lists.sourceforge.net>, Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

> and am told that I can download a nightly tarball. I did this, but when
> I try to compile it it fails with:
> ...
> /usr/include/linux/interrupt.h:44:25: asm/hardirq.h: No such file or
> directory

Looks like your kernel source tree was not configured. You need to run
'make config' (or one of its equivalents) and fully configure the
kernel tree before building the new ieee1394 drivers.

See my other email to you for more detailed instructions.

Regards,
Dan




