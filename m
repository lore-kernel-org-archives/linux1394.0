From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Large buffer for ARM in raw1394
Message-ID: <20030227142945.C25222@morpheus>
References: <20030227204314.3ddb491b.unrau@papillon.ru>
Mime-Version: 1.0
In-Reply-To: <20030227204314.3ddb491b.unrau@papillon.ru>; from unrau@papillon.ru on Thu, Feb 27, 2003 at 08:43:14PM +0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 27 11:31:16 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Unrau Alexander <unrau@papillon.ru>
Cc: linux1394-devel@lists.sourceforge.net

* Unrau Alexander (unrau@papillon.ru) wrote:
> Im need transfer ~20MBytes/sec from 1394 bus device to Linux-PC
> with asynchronous write block transactions.
> 
> Im propose use vmalloc()/vfree(), lock each memory page and
> optional mmap buffer to user address space.

That is precisely what you need to do. We have a special API dedicated
to this - see dma.c and dma.h in the ieee1394 directory. dv1394,
video1394, and raw1394 all make use of it.

Regards,
Dan



