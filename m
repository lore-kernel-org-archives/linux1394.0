From: Gene Heskett <gene.heskett@gmail.com>
Subject: Re: firewire question, kernel-2.6.38.4
Date: Sat, 30 Apr 2011 05:50:24 -0400
References: <201104281025.37767.gene.heskett@gmail.com>
	<20110429195221.6407f16d@stein> <20110430105026.1e4c97df@stein>
In-Reply-To: <20110430105026.1e4c97df@stein>
MIME-Version: 1.0
Message-Id: <201104300550.24271.gene.heskett@gmail.com>
Content-Type: Text/Plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Saturday, April 30, 2011 05:49:18 AM Stefan Richter did opine:

> On Apr 29 Stefan Richter wrote:
> > As far as the various FireWire related libraries are concerned, you
> > can keep old libraries from your distributor in /usr/lib and install
> > your own brand new stuff in /usr/local/lib as long as you make sure
> > that compiler and linker search /usr/local/{include,lib} first.
> 
> Hmm, I am wondering though:  What happens if there is a binary from the
> distributor which is linked against libraw1394 1.3.0 and libavc1394
> 0.5.3, but libavc1394 0.5.3 is rebuild by the user from source and
> linked against libraw1394 2.0.*?  Then said binary will be linked
> against both v1 and v2 of libraw1394.  Does anybody know if the dynamic
> linker can cope with this?

And that would have to be an option passed to configure on the cli?

-- 
Cheers, Gene
"There are four boxes to be used in defense of liberty:
 soap, ballot, jury, and ammo. Please use in that order."
-Ed Howdershelt (Author)
<http://tinyurl.com/ddg5bz>
<http://www.cantrip.org/gatto.html>
I poured spot remover on my dog.  Now he's gone.
		-- Steven Wright



