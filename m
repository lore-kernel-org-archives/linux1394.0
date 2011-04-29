Date: Fri, 29 Apr 2011 19:52:21 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: firewire question, kernel-2.6.38.4
Message-ID: <20110429195221.6407f16d@stein>
In-Reply-To: <201104291209.04106.gene.heskett@gmail.com>
References: <201104281025.37767.gene.heskett@gmail.com>
	<201104290935.46457.gene.heskett@gmail.com>
	<4DBACE00.6030000@ladisch.de>
	<201104291209.04106.gene.heskett@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Gene Heskett <gene.heskett@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Apr 29 Gene Heskett wrote:
> Similar problem:
> root@coyote lib]# /usr/local/bin/dvgrab -i
> /usr/local/bin/dvgrab: error while loading shared libraries: libraw1394.so.8: cannot open shared object file: No such file or directory
> 
> It wants the older version.
> 
> And I cannot even remake dvgrab, libavc1394 is linked against the old 
> libraw1394.so.8 I removed, and this is going to lead to dependency hell.

libavc1394 only depends on libraw1394 and libc at runtime.  I'm not sure
about buildtime requirements but it cannot be much more than make, gcc,
and libraw1394-devel.

Besides libavc1394, dvgrab also depends on:
  - librom1394 which is juts a part of the libavc1394 package,
  - libiec61883 which like libavc1394 depends (only) on libraw1394,
  - libdv which is only involved in data decoding, not in 1394 I/O,
    hence you don't need to rebuild libdv.

AFAIK kdenlive calls dvgrab for all FireWire I/O.  Hence it functionally
depends on dvgrab.

You can always check what is linked to which by
$ ldd $(which dvgrab)
$ ldd /usr/lib/libavc1394.so
etc.

As far as the various FireWire related libraries are concerned, you can
keep old libraries from your distributor in /usr/lib and install your own
brand new stuff in /usr/local/lib as long as you make sure that compiler
and linker search /usr/local/{include,lib} first.

[...]
> The thing I can't quite grok is that if I use synaptic to see if I can 
> remove the older versions, it takes about 50 pkgs out of the heart of 
> kde-4.6.2 with it, about 20 pkgs from vlc and the rest of the firewire 
> related libraries.

Apparently there are some programs in your distro that are built with
obscure old IEEE 1394 I/O backends which are linked against libraw1394 1.3.
Perhaps some of this old stuff cannot be built against libraw1394 2.0
because of removal of ancient API elements.

Note:

libraw1394 1.3.0 (i.e. libraw1394.so.8) can only use /dev/raw1394 which is
no longer available since kernel 2.6.37.  Or in other words, in order to
keep using libraw1394 1.3.0, you need kernel 2.6.36.y or older and the
kernel needs to be configured with CONFIG_IEEE1394,
CONFIG_IEEE1394_OHCI1394, and CONFIG_IEEE1394_RAW1394.

libraw1394 2.0.* on the other hand (i.e. libraw1394.s.11) automatically
works with /dev/raw1394 or one or more /dev/fw* depending on what is
exposed by the kernel.  The programs and libraries on top of libraw1394
does not notice.  (Also, to expand on another point of the previous
discussion, there never were any other programs than libraw1394 itself that
accessed /dev/raw1394.  Back in the 2.3 kernel days, raw1394 was designed
to be used through libraw1394 alone.)
-- 
Stefan Richter
-=====-==-== -=-- ===-=
http://arcgraph.de/sr/



