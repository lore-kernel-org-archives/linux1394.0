From: Unrau Alexander <unrau@papillon.ru>
Subject: Re: Large buffer for ARM in raw1394
Message-Id: <20030321160655.54e54a56.unrau@papillon.ru>
In-Reply-To: <20030227142945.C25222@morpheus>
References: <20030227204314.3ddb491b.unrau@papillon.ru>
	<20030227142945.C25222@morpheus>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 21 03:00:03 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> That is precisely what you need to do. We have a special API dedicated
> to this - see dma.c and dma.h in the ieee1394 directory. dv1394,
> video1394, and raw1394 all make use of it.

Im need allocate large (several megabytes) block ARM memory,
and have fast access to it from userspace application.

It need for developed custom device (CCD camera) based on
the chip TSB43AA82A which not supported isochronous transfer.

I see two way of solution this problem:
1. Write new hi-level driver with needed me functionality,
   but most part of this functionality already present in raw1394.
2. Propose modify raw1394 for add access to ARM block from user
   space. But in current version of the raw1394, mmap already used for
   isochronous recieve/transmit.
   May be alloc offset range from begin of file for various types
   of memory mapped blocks? (Or it is bad idea?)

I do not know what me solution this problem?

-- 
Unrau Alexander
Papillon Systems
ICQ#66740044



