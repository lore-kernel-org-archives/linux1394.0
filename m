From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: (complete) Re: Video1394 Conversion to PCI DMA
Message-ID: <20030202164234.A24843@morpheus>
References: <20030201055648.GO18286@phunnypharm.org> <20030202175147.GS18286@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030202175147.GS18286@phunnypharm.org>; from bcollins@debian.org on Sun, Feb 02, 2003 at 12:51:47PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  2 13:45:51 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

* Ben Collins (bcollins@debian.org) wrote:
> Why are we screwed? Because video1394, raw1394 and dv1394 are using
> base 0 ioctl cmd numbers and not standard allocated major based ioctl's.

Ouch, that occurred to me before but I did not know how to fix it :(.

Also raw1394 uses indirection in some ioctls (passing pointers that
the kernel needs to follow). I'm guessing this will need some
attention too.

raw1394 is a good candidate for fixing because ioctl() is only used by
the rawiso code, which is very new, so breaking the API is OK. The
majority of raw1394 functions go through read() and write(). (wait a
minute, this might be a problem too, if any of the read()/write()
commands pass pointers...)

I think we can leave dv1394 as-is. It's near the end of its life
anyway - you can already do everything dv1394 can do in user-space
with the new rawiso code. Any application that uses dv1394 should
be thinking about switching to rawiso soon.

Regards,
Dan



