Subject: Re: 1394 on 32 bit architectures
References: <20021022122400.GO536@phunnypharm.org>
	<Pine.LNX.4.44.0210221345440.2021-100000@jeckle.adv>
	<20021022130843.GQ536@phunnypharm.org>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <20021022130843.GQ536@phunnypharm.org>
Message-ID: <m3vg3u8fvn.fsf@DK300KRH.bang-olufsen.dk>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 22 11:54:06 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Matthew Spencer <mxs@adv.sonybpe.com>, linux1394-devel@lists.sourceforge.net

Ben Collins <bcollins@debian.org> writes:


[...]

> > I am looking into removing the need to 64 bit registers for 32 bit 
> > architectures in a way that can easily be merged into the head of the 1394 
> > repository, this will be needed for arm architectures to work with the 
> > current 1394 drivers.  Who should I be talking to in order to get these 
> > patches merged with the head?
> 
> Look. This sounds like a problem in your compiler or your system. It's
> not a bug in linux1394. Besides, we are making use mostly of u64, which
> should be defined on your system to a 64bit data type. I don't care if
> it's a long long or a "really freaking long", so long as it is 64bits.

That would be a cool type modifier, though.

Kristian




