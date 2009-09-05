Date: Sat, 5 Sep 2009 15:37:31 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Another broken OHCI 1.1 chip. Remove dual buffer code from
	firewire-ohci?
In-Reply-To: <20090905125304.29552.qmail@stuge.se>
Message-ID: <tkrat.02a6faaa74790deb@s5r6.in-berlin.de>
References: <4A7C34A6.3030306@s5r6.in-berlin.de>
	<1249656488.3886.36.camel@localhost.localdomain>
	<4A7C7749.9080209@s5r6.in-berlin.de>
	<27dd34e60908101608n46156f3eg62b4b5e360a2e79@mail.gmail.com>
	<4A9E7629.60007@s5r6.in-berlin.de>
	<1251902998.3383.15.camel@localhost.localdomain>
	<4A9FF6D6.6000706@s5r6.in-berlin.de>
	<20090905125304.29552.qmail@stuge.se>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Stuge <peter@stuge.se>
Cc: linux1394-devel@lists.sourceforge.net

On  5 Sep, Peter Stuge wrote:
> Stefan Richter wrote:
>> I'd say let's wait and see whether there will be interest to use
>> the iso part of the ABI without libraw1394 or libdc1394 as
>> middleman.
> 
> Needing the library in between is probably fine for most as long as
> it doesn't cost a lot of performance - which I doubt.
> 
> ABI might matter more for closed source applications, depending on
> the library licenses, but ok..

The libdc1394 and libraw1394 licenses are generally OK for closed source
applications (they are LGPL), though there might be cases where
dependence on a copyleft library is not desired by a vendor or
developer, closed source or otherwise.

The most apparent cost of libraw1394 is that its API is very low-level
and misses basic functionality:

  - While the raw1394 ABI is AFAICS safe against races with bus resets
    (generation changes vs. node ID changes), libraw1394's API is not.

  - libraw1394's API forces clients to implement topology analysis and
    node discovery at the bare IEEE 1394 level.

  - No access to features like the kernel's config ROM caches of all
    nodes, adding descriptors to the local config ROM, querying the
    maximum possible speed for isochronous streams, automated
    reallocation and deallocation of isochronous channels and bandwidth.

> Of course it's always way best to have apps without dependencies, but
> if the complexity in, say, libraw1394 is always needed for getting an
> appropriately cooked interface to the data, then better have it in a
> library than in the kernel I think.

The isochronous reception part of <linux/firewire-cdev.h> seems to be
the only one that is really tricky; the rest looks straight-forward at
least to me.  Except for the usual rough edges of ioctl based
interfaces, i.e. not being truly type safe, and for the need of (mostly
trivial) boiler plate code like /dev/fw* file selection and so on.

Compared to that, the raw1394 ABI is more obscure and was never intended
to be used without libraw1394 AFAIU.
-- 
Stefan Richter
-=====-==--= =--= --=-=
http://arcgraph.de/sr/




