Date: Sat, 30 Apr 2011 10:50:26 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: firewire question, kernel-2.6.38.4
Message-ID: <20110430105026.1e4c97df@stein>
In-Reply-To: <20110429195221.6407f16d@stein>
References: <201104281025.37767.gene.heskett@gmail.com>
	<201104290935.46457.gene.heskett@gmail.com>
	<4DBACE00.6030000@ladisch.de>
	<201104291209.04106.gene.heskett@gmail.com>
	<20110429195221.6407f16d@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Gene Heskett <gene.heskett@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Apr 29 Stefan Richter wrote:
> As far as the various FireWire related libraries are concerned, you can
> keep old libraries from your distributor in /usr/lib and install your own
> brand new stuff in /usr/local/lib as long as you make sure that compiler
> and linker search /usr/local/{include,lib} first.

Hmm, I am wondering though:  What happens if there is a binary from the
distributor which is linked against libraw1394 1.3.0 and libavc1394 0.5.3,
but libavc1394 0.5.3 is rebuild by the user from source and linked against
libraw1394 2.0.*?  Then said binary will be linked against both v1 and v2
of libraw1394.  Does anybody know if the dynamic linker can cope with this?
-- 
Stefan Richter
-=====-==-== -=-- ====-
http://arcgraph.de/sr/



