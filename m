Date: Wed, 20 Jun 2007 03:19:12 +0200
From: Luka =?UTF-8?Q?Prin=C4=8Di=C4=8D?= / Nova Viator <nova@viator.si>
Subject: Re: [FFADO-devel] edirol fa-101 on debian (own kernel)
Message-Id: <20070620031912.05b9f099.nova@viator.si>
In-Reply-To: <46767DBB.4010606@joow.be>
References: <20070515001823.0a2ab3e4.nova@viator.si> <46496E7E.40901@joow.be>
	<46499295.8010009@s5r6.in-berlin.de>
	<1182116889.4624.40.camel@wonko>
	<4675B46F.5010102@s5r6.in-berlin.de> <467626F9.50409@joow.be>
	<46767515.5080203@s5r6.in-berlin.de> <46767DBB.4010606@joow.be>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sourceforge.net

On Mon, 18 Jun 2007 14:42:35 +0200
Pieter Palmers <pieterp@joow.be> wrote:
> Stefan Richter wrote:
> >> Something happened, that's for sure. But I didn't figure it out yet. 
> >> (and it will take another month before I have time to do it).
> > Would be good if you could recall which software versions (notably
> > kernel version) worked and which broke.
> Indeed it would... but that's part of 'figuring it out' and hence will 
> have to wait for a while :/.


hi all!

thanks for all the responses.

i managed to put the thing to work and it was quite simple, and, unfortunately i don't know what caused previous malfunctions.

all i did was the following on my debian unstable machine i just

apt-get all build-dependencies for libraw1394, libfreebob0 and jackd.
i then apt-got -b source libraw1394, libfreebob0 and jackd, which means apt-get fetched the source packages and built them. i then installed all binary packages, and it just worked.

to wrap it up, it's a kernel 2.6.21
and
libraw1394-8                    1.2.1-3
libraw1394-dev                  1.2.1-3
libfreebob0                     1.0.3+svn443-2
libfreebob0-dev                 1.0.3+svn443-2
jackd                           0.103.0-5

hope someone helps this.

i will now try to put it to work on my thinkpad with a pccard-firewire interface, which seem to be somewhat of a problem. any suggestions? it seems to be a VIA chip.
16:00.0 FireWire (IEEE 1394): VIA Technologies, Inc. IEEE 1394 Host Controller (rev 80)


ll.
-- 
I have a map of the United States.  It's actual size.  I spent last summer
folding it.  People ask me where I live, and I say, "E6".
		-- Steven Wright

+ http://viator.si



