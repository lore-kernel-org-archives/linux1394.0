Subject: Re: [PATCH] firewire:queue the right number of data
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <488DA97D.6020603@s5r6.in-berlin.de>
References: <416453059.30160@ustc.edu.cn> <48834500.2050507@s5r6.in-berlin.de>
	<1217228630.13961.25.camel@pisces.mit.edu>
	<488DA7DD.7050309@s5r6.in-berlin.de>
	<488DA97D.6020603@s5r6.in-berlin.de>
Date: Mon, 28 Jul 2008 08:35:30 -0700
Message-Id: <1217259330.13961.30.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>, linux 1394 development list <linux1394-devel@lists.sourceforge.net>, JiSheng Zhang <jszhang3@mail.ustc.edu.cn>, Mikael Pettersson <mikpe@it.uu.se>

On Mon, 2008-07-28 at 13:11 +0200, Stefan Richter wrote:
> PS:  Does libdc1394's juju backend perform any block read requests at
> all?  Quadlet read requests and lock requests with quadlet-sized
> response should be fine before and after the kernel fix on 64/64 and
> 32/64 bit userland/kernel setups, from what I have seen how the bug
> looks like from libraw1394's perspective.

libdc1394 generally only performs quadlet-sized reads, so there is hope.

Before the fix, the kernel would duplicate the read data twice for
quadlet reads on 64-bit.  The data would appear at the data[] pointer
and after sizeof() bytes.  With the fix, the data now only appears at
data[].

However, it would be safe for us to continue the duplication in the case
of quadlet-sized reads.  That would allow apps that depended on the bug
(like libdc1394) to keep working in the case of quadlet reads.

I'll work on a patch today.

-David




