Message-ID: <20110430143237.16440.qmail@stuge.se>
Date: Sat, 30 Apr 2011 16:32:37 +0200
From: Peter Stuge <peter@stuge.se>
Subject: Re: firewire question, kernel-2.6.38.4
References: <201104281025.37767.gene.heskett@gmail.com>
	<201104290935.46457.gene.heskett@gmail.com>
	<4DBACE00.6030000@ladisch.de>
	<201104291209.04106.gene.heskett@gmail.com>
	<20110429195221.6407f16d@stein> <20110430105026.1e4c97df@stein>
MIME-Version: 1.0
In-Reply-To: <20110430105026.1e4c97df@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> What happens if there is a binary from the distributor which is
> linked against libraw1394 1.3.0 and libavc1394 0.5.3, but
> libavc1394 0.5.3 is rebuild by the user from source and linked against
> libraw1394 2.0.*?  Then said binary will be linked against both v1 and
> v2 of libraw1394.  Does anybody know if the dynamic linker can cope
> with this?

Only if v1 and v2 have all distinct symbols; ie. are ABI
incompatible. I believe they are intended to be ABI compatible, and
then the linker can not sort things out. It will just pick the first
it finds that seems to match.


//Peter



