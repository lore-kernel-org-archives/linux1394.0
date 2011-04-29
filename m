From: Gene Heskett <gene.heskett@gmail.com>
Subject: Re: firewire question, kernel-2.6.38.4
Date: Fri, 29 Apr 2011 09:35:46 -0400
References: <201104281025.37767.gene.heskett@gmail.com>
	<201104290718.44117.gene.heskett@gmail.com>
	<4DBAB03C.5050002@ladisch.de>
In-Reply-To: <4DBAB03C.5050002@ladisch.de>
MIME-Version: 1.0
Message-Id: <201104290935.46457.gene.heskett@gmail.com>
Content-Type: Text/Plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Friday, April 29, 2011 09:17:14 AM Clemens Ladisch did opine:

> Gene Heskett wrote:
> > Apr 29 06:46:45 coyote klogd: firewire_ohci: AR evt_bus_reset,
> > generation 12 ...
> > Apr 29 06:46:45 coyote klogd: firewire_core: skipped bus generations,
> > destroying all nodes Apr 29 06:46:45 coyote klogd: firewire_core:
> > rediscovered device fw0 Apr 29 06:46:45 coyote klogd: firewire_ohci:
> > AT spd 0 tl 09, ffc1 -> ffc0, ack_pending , QR req, fffff0000400 Apr
> > 29 06:46:45 coyote klogd: firewire_ohci: AR spd 0 tl 09, ffc0 ->
> > ffc1, ack_complete, QR resp = 04048001 Apr 29 06:46:45 coyote klogd:
> > firewire_ohci: AT spd 0 tl 0a, ffc1 -> ffc0, ack_pending , QR req,
> > fffff0000404 Apr 29 06:46:45 coyote klogd: firewire_ohci: AR spd 0 tl
> > 0a, ffc0 -> ffc1, ack_complete, QR resp = 31333934
> 
> Here the PC begins to read the device's configuration ROM, ...
> 
> > Apr 29 06:46:45 coyote klogd: firewire_ohci: AR evt_bus_reset,
> > generation 14
> 
> ... but is interrupted by a bus reset; so it tries again:
> > Apr 29 06:46:45 coyote klogd: firewire_core: skipped bus generations,
> > destroying all nodes Apr 29 06:46:46 coyote klogd: firewire_core:
> > rediscovered device fw0 Apr 29 06:46:46 coyote klogd: firewire_ohci:
> > AT spd 0 tl 23, ffc1 -> ffc0, ack_pending , QR req, fffff0000400 Apr
> > 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 23, ffc0 ->
> > ffc1, ack_complete, QR resp = 04048001 (snipped)
> > Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 05, ffc1 ->
> > ffc0, ack_pending , QR req, fffff0000450 Apr 29 06:46:46 coyote
> > klogd: firewire_ohci: AR spd 0 tl 05, ffc0 -> ffc1, ack_complete, QR
> > resp = 536f6e79 Apr 29 06:46:46 coyote klogd: firewire_core: created
> > device fw1: GUID 08004601044684e4, S100
> 
> Now the configuration ROM has been read, and the device has been
> initialized correctly and completely.
> 
> > Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 06, ffc1 ->
> > ffc0, ack_complete, BW req, fffff0000b00 8,0 Apr 29 06:46:46 coyote
> > klogd: firewire_ohci: AR spd 0 tl 06, ffc0 -> ffc1, ack_pending , BW
> > req, fffff0000d00 8,0 Apr 29 06:46:46 coyote klogd: firewire_ohci: AT
> > spd 0 tl 06, ffc1 -> ffc0, ack_complete, W resp
> 
> Apparently, many distributions have some udev rule that runs a program
> that pokes at AV/C devices.  My crystal ball tells me this is a SUBUNIT
> INFO command with a response of NOT IMPLEMENTED.
> 
> Anyway, this doesn't hurt.
> 
> > Apr 29 06:46:48 coyote klogd: firewire_core: giving up on config rom
> > for node id ffc0
> 
> Now this is strange: device initialization was completed, the kernel has
> not actually tried to access the device, but now we are in the init code
> again, and it thinks it cannot access the device.  Farewell, /dev/fw1,
> we barely knew you.  :-(
> 
> Stefan, I don't quite understand this asynchronous device lifetime
> stuff, but might it be possible that some work from the previous
> duplicated or aborted bus reset was still queued, gets executed
> afterwards (or in parallel?), and fails its read transactions due to a
> now wrong
> generation value?
> 
> > Apr 29 06:46:59 coyote klogd: firewire_ohci: AR evt_bus_reset,
> > generation 16 Apr 29 06:46:59 coyote klogd: firewire_ohci: 1 selfIDs,
> > generation 16, local node ID ffc0 Apr 29 06:46:59 coyote klogd:
> > firewire_ohci: selfID 0: 807f8c52, phy 0 [--.] S400 gc=63 -3W Lci
> 
> A bus reset without the device; apparently you unplugged it.

Yes, turn it off TBE.

> > > Applications are supposed to use libraw1394, and that one has
> > > support for the new stack.
> > 
> > Since the firewire stack was redone, what, 2 or 3 years ago, I would
> > now assume that applications requesting the raw1394 facilities would
> > be transparently handed off to libraw1394 by now.
> 
> Applications that do not use libraw1394 would try to access /dev/raw1394
> directly and would fail.  However, libraw1394 has always been the
> preferred way.
> 
> > Attempting to launch 'dvgrab-3.2 -i' also fails, with this message on
> > the console:
> > [root@coyote ~]# dvgrab -i
> > raw1394 - failed to get handle: No such file or directory.
> 
> Check the permission bits on /dev/fw1; but it's likely that it does not
> even exist because of the bug in the new device initialization code.
> 
I have seen them come and go.  The camera is off ATM:
gene@coyote ~]$ ls -l /dev/fw*
crw-rw---- 1 root video 251, 0 Apr 27 23:17 /dev/fw0

Turn it on and:
[gene@coyote ~]$ ls -l /dev/fw*
crw-rw----  1 root video 251, 0 Apr 27 23:17 /dev/fw0
crw-rw----+ 1 root video 251, 1 Apr 29 09:19 /dev/fw1

> > /usr/share/doc/libraw1394-utils-2.0.5
> 
> This version is OK.

How about the earlier one, I had to remove the 2.0.5 devel pkg before 
dvgrab would build.  I can't remove the earlier version as it will take 
quite a few libs and major pieces of kde with it, so I now have:

[root@coyote dvgrab-3.5]# updatedb;locate raw1394
/amandatapes/Dailys/slot12/etc-recovery/makedev.d/libraw1394.conf
/etc/makedev.d/libraw1394.conf
/lib/modules/2.6.33.7-pclos6.bfs/kernel/drivers/ieee1394/raw1394.ko.gz
/usr/include/libraw1394
/usr/include/libraw1394/csr.h
/usr/include/libraw1394/ieee1394.h
/usr/include/libraw1394/raw1394.h
/usr/lib/libraw1394.la
/usr/lib/libraw1394.so
/usr/lib/libraw1394.so.11
/usr/lib/libraw1394.so.11.0.1
/usr/lib/libraw1394.so.8
/usr/lib/libraw1394.so.8.2.0
/usr/lib/pkgconfig/libraw1394.pc
/usr/share/doc/libraw1394-utils-2.0.5
/usr/share/doc/libraw1394_8-devel-1.3.0
/usr/share/doc/libraw1394-utils-2.0.5/AUTHORS
/usr/share/doc/libraw1394-utils-2.0.5/README
/usr/share/doc/libraw1394_8-devel-1.3.0/AUTHORS
/usr/share/doc/libraw1394_8-devel-1.3.0/NEWS
/usr/share/doc/libraw1394_8-devel-1.3.0/README
/usr/src/dvgrab-3.5/raw1394util.c
/usr/src/dvgrab-3.5/raw1394util.h
/usr/src/dvgrab-3.5/raw1394util.o
/usr/src/dvgrab-3.5/.deps/raw1394util.Po
/usr/src/kernel-devel-2.6.33.7-pclos6.bfs/drivers/ieee1394/raw1394-private.h
/usr/src/kernel-devel-2.6.33.7-pclos6.bfs/drivers/ieee1394/raw1394.h
/usr/src/linux-2.6.38.4-pclos1/Documentation/ABI/removed/raw1394
/var/cache/apt/archives/libraw1394-devel-2.0.5-1pclos2010.i586.rpm
/var/cache/apt/archives/libraw1394_11-2.0.5-1pclos2010.i586.rpm
/var/cache/apt/archives/libraw1394_8-devel-1.3.0-4pclos2010.i586.rpm

This listing is stripped so you can see it all even if it doesn't apply.

Ok, I just pulled in the tarball for dvgrab-3.5 and installed -devel pkgs 
till ./configure was happy, along with g++ stuffs, built and installed 
it in /usr/local.  It also returns this same raw1394 error, for both root 
and the user, me.  And I don't see a way to tell it to use /dev/fw0 or 1 
in its help screen.  I guess they really trust their discovery code.
 
> > /etc/makedev.d/libraw1394.conf
> > The .conf file listed above seems odd though, so here it is:
> > # Device nodes used by libraw1394
> > (http://sourceforge.net/projects/libraw1394/) # This file last
> > updated 30 August 2001.
> > c $ROOT                171   0  1   1 raw1394
> > c $ROOT                172   0  1   1 video1394
> > 
> > Last updated 10 years ago?  That does not pass the smell test. :)
> 
> It's just superfluous.
> 
And could be nuked I suppose...
> 
> Regards,
> Clemens

Thanks Clemens.

-- 
Cheers, Gene
"There are four boxes to be used in defense of liberty:
 soap, ballot, jury, and ammo. Please use in that order."
-Ed Howdershelt (Author)
<http://tinyurl.com/ddg5bz>
<http://www.cantrip.org/gatto.html>
There are three things I always forget.  Names, faces -- the third I
can't remember.
		-- Italo Svevo



