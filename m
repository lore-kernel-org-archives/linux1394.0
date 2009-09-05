Message-ID: <20090905125304.29552.qmail@stuge.se>
Date: Sat, 5 Sep 2009 14:53:04 +0200
From: Peter Stuge <peter@stuge.se>
Subject: Re: Another broken OHCI 1.1 chip. Remove dual buffer code from
	firewire-ohci?
References: <4A7C34A6.3030306@s5r6.in-berlin.de>
	<1249656488.3886.36.camel@localhost.localdomain>
	<4A7C7749.9080209@s5r6.in-berlin.de>
	<27dd34e60908101608n46156f3eg62b4b5e360a2e79@mail.gmail.com>
	<4A9E7629.60007@s5r6.in-berlin.de>
	<1251902998.3383.15.camel@localhost.localdomain>
	<4A9FF6D6.6000706@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <4A9FF6D6.6000706@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> I'd say let's wait and see whether there will be interest to use
> the iso part of the ABI without libraw1394 or libdc1394 as
> middleman.

Needing the library in between is probably fine for most as long as
it doesn't cost a lot of performance - which I doubt.

ABI might matter more for closed source applications, depending on
the library licenses, but ok..

Of course it's always way best to have apps without dependencies, but
if the complexity in, say, libraw1394 is always needed for getting an
appropriately cooked interface to the data, then better have it in a
library than in the kernel I think.


//Peter



