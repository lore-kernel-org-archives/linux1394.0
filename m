From: Ben Collins <bcollins@debian.org>
Subject: Re: (complete) Re: Video1394 Conversion to PCI DMA
Message-ID: <20030202215700.GV18286@phunnypharm.org>
References: <20030201055648.GO18286@phunnypharm.org> <20030202175147.GS18286@phunnypharm.org> <20030202164234.A24843@morpheus>
Mime-Version: 1.0
In-Reply-To: <20030202164234.A24843@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  2 14:01:47 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Feb 02, 2003 at 04:42:34PM -0500, Dan Maas wrote:
> * Ben Collins (bcollins@debian.org) wrote:
> > Why are we screwed? Because video1394, raw1394 and dv1394 are using
> > base 0 ioctl cmd numbers and not standard allocated major based ioctl's.
> 
> Ouch, that occurred to me before but I did not know how to fix it :(.
> 
> Also raw1394 uses indirection in some ioctls (passing pointers that
> the kernel needs to follow). I'm guessing this will need some
> attention too.
> 
> raw1394 is a good candidate for fixing because ioctl() is only used by
> the rawiso code, which is very new, so breaking the API is OK. The
> majority of raw1394 functions go through read() and write(). (wait a
> minute, this might be a problem too, if any of the read()/write()
> commands pass pointers...)

Passing pointers is ok aslong as we provide a conversion for the ioctl
(check arch/sparc64/kernel/ioctl32.c for examples).

In read/write we have to have some extra things. I recall dealing with
this in raw1394 aswell. All pointers are passed as 64bit types.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



