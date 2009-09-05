Message-ID: <20090905135518.8676.qmail@stuge.se>
Date: Sat, 5 Sep 2009 15:55:18 +0200
From: Peter Stuge <peter@stuge.se>
Subject: Re: libraw1394 and kernel API/ABI
References: <4A7C34A6.3030306@s5r6.in-berlin.de>
	<1249656488.3886.36.camel@localhost.localdomain>
	<4A7C7749.9080209@s5r6.in-berlin.de>
	<27dd34e60908101608n46156f3eg62b4b5e360a2e79@mail.gmail.com>
	<4A9E7629.60007@s5r6.in-berlin.de>
	<1251902998.3383.15.camel@localhost.localdomain>
	<4A9FF6D6.6000706@s5r6.in-berlin.de>
	<20090905125304.29552.qmail@stuge.se>
	<tkrat.02a6faaa74790deb@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <tkrat.02a6faaa74790deb@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> >> I'd say let's wait and see whether there will be interest to use
> >> the iso part of the ABI without libraw1394 or libdc1394 as
> >> middleman.
> > 
> > Needing the library in between is probably fine for most as long as
> > it doesn't cost a lot of performance - which I doubt.
..
> The most apparent cost of libraw1394 is that its API is very
> low-level and misses basic functionality:

Boo. These are all really pretty bad IMO.


> > Of course it's always way best to have apps without dependencies, but
> > if the complexity in, say, libraw1394 is always needed for getting an
> > appropriately cooked interface to the data, then better have it in a
> > library than in the kernel I think.
> 
> The isochronous reception part of <linux/firewire-cdev.h> seems to be
> the only one that is really tricky; the rest looks straight-forward at
> least to me.  Except for the usual rough edges of ioctl based
> interfaces, i.e. not being truly type safe, and for the need of (mostly
> trivial) boiler plate code like /dev/fw* file selection and so on.
> 
> Compared to that, the raw1394 ABI is more obscure and was never intended
> to be used without libraw1394 AFAIU.

Sorry, are you weighing raw1394 against firewire-cdev? I was more on
the track of weighing libraw1394 vs. (firewire-cdev, or would it be
raw1394 based on firewire-cdev?)

My use of 1394 is for video transport. If there is a nice kernel ABI
(firewire-cdev?) that I can use without a lot of extra work then
that's absolutely the ideal. If I'm better off using a library that's
OK too, but I would prefer using the kernel interface at this point,
because the user impression is that libraw1394 is lagging behind a
little.


//Peter



