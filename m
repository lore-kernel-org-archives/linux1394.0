Message-ID: <3DBBED93.4000701@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: rawiso update & documentation
References: <20021025233437.A15431@morpheus> <3DBADF52.2040609@ict.tuwien.ac.at> <20021026144542.A16521@morpheus> <20021026152431.A16615@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 27 05:45:01 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

Dan Maas wrote:
> * Dan Maas (dmaas@maasdigital.com) wrote:
> Just had an idea - what if I implemented the old ISO API in terms of
> the new API, and offer both? I think this is possible.
> 
> My intention was never to get rid of the old API; of course we need to
> keep it for backwards compatibility. In rawiso the old API still
> exists, side-by-side with the new code.

At least in the short term the old API should stay working, so that old 
applications keep working. We can mark the functions as "depricated" in 
raw1394.h, but they should be available for at least some time. In the 
long term (after applications developers had time to switch to the new 
API), we might consider dropping that support.

> It occurred to me that we might be able to eliminate a ton of kernel
> code by switching dv1394 and video1394 to use the new hpsb_iso
> interface (the kernel-level counterpart of rawiso). I'll look into
> this as an option later.

That is definitely a good idea. I always disliked that ohci dependent 
stuff. If we have an appropriate interface in the core driver, than no 
other module than the lowlevel drivers should directly access the hardware.

Manfred




