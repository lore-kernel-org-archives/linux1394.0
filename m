Message-ID: <417386497.23432@ustc.edu.cn>
Date: Wed, 30 Jul 2008 10:52:53 +0800
From: JiSheng Zhang <jszhang3@mail.ustc.edu.cn>
Subject: Re: [PATCH] firewire:queue the right number of data
Message-ID: <20080730105253.272a302e@debian>
In-Reply-To: <417259719.32138@ustc.edu.cn>
References: <416453059.30160@ustc.edu.cn> <48834500.2050507@s5r6.in-berlin.de>
	<1217228630.13961.25.camel@pisces.mit.edu>
	<488DA7DD.7050309@s5r6.in-berlin.de>
	<488DA97D.6020603@s5r6.in-berlin.de> <417259719.32138@ustc.edu.cn>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux 1394 development list <linux1394-devel@lists.sourceforge.net>, Mikael Pettersson <mikpe@it.uu.se>

On Mon, 28 Jul 2008 08:35:30 -0700
David Moore <dcm@MIT.EDU> Wrote:

> On Mon, 2008-07-28 at 13:11 +0200, Stefan Richter wrote:
> > PS:  Does libdc1394's juju backend perform any block read requests at
> > all?  Quadlet read requests and lock requests with quadlet-sized
> > response should be fine before and after the kernel fix on 64/64 and
> > 32/64 bit userland/kernel setups, from what I have seen how the bug
> > looks like from libraw1394's perspective.
> 
> libdc1394 generally only performs quadlet-sized reads, so there is hope.
> 
> Before the fix, the kernel would duplicate the read data twice for
> quadlet reads on 64-bit.  The data would appear at the data[] pointer
> and after sizeof() bytes.  With the fix, the data now only appears at
With the bug, the kernel not only place the first 4 bytes of data twice,
but also lost the last 4 bytes of data. If libdc1394 perform block read
it will lost the last 4 bytes.
> data[].
> 
> However, it would be safe for us to continue the duplication in the case
> of quadlet-sized reads.  That would allow apps that depended on the bug
what about just patch libdc1394?
> (like libdc1394) to keep working in the case of quadlet reads.
> 
> I'll work on a patch today.
> 
> -David
> 
Best Regards,
JiSheng



