From: Gene Heskett <gene.heskett@gmail.com>
Subject: Re: firewire question, kernel-2.6.38.4
Date: Fri, 29 Apr 2011 07:18:44 -0400
References: <201104281025.37767.gene.heskett@gmail.com>
	<4DBA61E6.6030206@ladisch.de>
In-Reply-To: <4DBA61E6.6030206@ladisch.de>
MIME-Version: 1.0
Message-Id: <201104290718.44117.gene.heskett@gmail.com>
Content-Type: Text/Plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Friday, April 29, 2011 06:48:15 AM Clemens Ladisch did opine:

> (redirected from lkml to linux1394-devel)
> 
> Gene Heskett wrote:
> > Greetings all;
> > 
> > Does kernel-2.6.38.4 have a firewire problem?
> 
> Does this question imply that some earlier kernel works for you?
> 
Yes, and no.  Kdenlive is the currently blessed with support program for 
this,  it grew camera controls according to its ChangeLog back in 2006.
However, it is as yet unable to access this camera 5 years later, and 
when I saw the apparent failure to init the port, I am assuming it is 
a regression.

FWIW, kino-1.3.4, which has been an orphan for several years now, does 
work for all functions as long as you give the transport time to complete 
the last command.

That, coupled with the failure msgs, is what made me ask the question.

> > I get, when I plug the cable in and turn on my movie camera, this in
> > the messages log:
> > 
> > Apr 27 23:20:21 coyote klogd: firewire_core: skipped bus generations,
> > destroying all nodes
> 
> The "skipped bus generations" happens when there are multiple bus resets
> in succession.  In theory, the devices are supposed to have a debouncing
> circuit to avoid this, but in practice, old ones don't have one, or your
> cable's connector may be flaky.

The cable(s, I have 2) performs flawlessly with kino.  Zero noise in a 
playback even when the camera and cable are in motion.
 
> Bus resets happen when devices are being (un)plugged or when some
> configuration settings change; they are not really a problem if the bus
> eventually settles down.
> 
> > Apr 27 23:20:22 coyote klogd: firewire_core: rediscovered device fw0
> 
> /dev/fw0 is the FireWire controller itself.
> 
> > Apr 27 23:20:22 coyote klogd: firewire_core: phy config: card 0, new
> > root=ffc1, gap_count=5 Apr 27 23:20:22 coyote klogd: firewire_core:
> > skipped bus generations, destroying all nodes Apr 27 23:20:22 coyote
> > klogd: firewire_core: rediscovered device fw0
> 
> More bus resets.

But always exactly 2.
 
> > Apr 27 23:20:22 coyote klogd: firewire_core: created device fw1: GUID
> > 08004601044684e4, S100
> 
> This is your camera (080046 = Sony).
> 
> This message implies that the PC was able to read at least some of the
> device's registers, ...
> 
> > Apr 27 23:20:25 coyote klogd: firewire_core: giving up on config rom
> > for node id ffc0
> 
> ... but not all of them.
> 
> Please enable some debugging by executing
>   echo 3 > /sys/module/firewire_ohci/parameters/debug
> and try plugging it in again; this will result in many more messages.

And here is that snip:
Apr 29 06:46:45 coyote klogd: firewire_ohci: AR evt_bus_reset, generation 12
Apr 29 06:46:45 coyote klogd: firewire_ohci: AR evt_bus_reset, generation 12
Apr 29 06:46:45 coyote klogd: firewire_ohci: 2 selfIDs, generation 13, local node ID ffc1
Apr 29 06:46:45 coyote klogd: firewire_ohci: selfID 0: 807f0882, phy 0 [p..] S100 gc=63 +0W Lci
Apr 29 06:46:45 coyote klogd: firewire_ohci: selfID 0: 817f8c70, phy 1 [-c.] S400 gc=63 -3W Lc
Apr 29 06:46:45 coyote klogd: firewire_core: skipped bus generations, destroying all nodes
Apr 29 06:46:45 coyote klogd: firewire_core: rediscovered device fw0
Apr 29 06:46:45 coyote klogd: firewire_core: phy config: card 0, new root=ffc1, gap_count=5
Apr 29 06:46:45 coyote klogd: firewire_ohci: AT spd 0 tl 09, ffc1 -> ffc0, ack_pending , QR req, fffff0000400
Apr 29 06:46:45 coyote klogd: firewire_ohci: AR spd 0 tl 09, ffc0 -> ffc1, ack_complete, QR resp = 04048001
Apr 29 06:46:45 coyote klogd: firewire_ohci: AT ack_complete, PHY 01c50000 fe3affff
Apr 29 06:46:45 coyote klogd: firewire_ohci: AT spd 0 tl 0a, ffc1 -> ffc0, ack_pending , QR req, fffff0000404
Apr 29 06:46:45 coyote klogd: firewire_ohci: AR spd 0 tl 0a, ffc0 -> ffc1, ack_complete, QR resp = 31333934
Apr 29 06:46:45 coyote klogd: firewire_ohci: AR evt_bus_reset, generation 14
Apr 29 06:46:45 coyote klogd: firewire_ohci: AR evt_bus_reset, generation 14
Apr 29 06:46:45 coyote klogd: firewire_ohci: 2 selfIDs, generation 15, local node ID ffc1
Apr 29 06:46:45 coyote klogd: firewire_ohci: selfID 0: 80450880, phy 0 [p..] S100 gc=5 +0W Lc
Apr 29 06:46:45 coyote klogd: firewire_ohci: selfID 0: 81458c72, phy 1 [-c.] S400 gc=5 -3W Lci
Apr 29 06:46:45 coyote klogd: firewire_core: skipped bus generations, destroying all nodes
Apr 29 06:46:46 coyote klogd: firewire_core: rediscovered device fw0
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 23, ffc1 -> ffc0, ack_pending , QR req, fffff0000400
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 23, ffc0 -> ffc1, ack_complete, QR resp = 04048001
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 26, ffc1 -> ffc0, ack_pending , QR req, fffff0000404
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 26, ffc0 -> ffc1, ack_complete, QR resp = 31333934
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 27, ffc1 -> ffc0, ack_pending , QR req, fffff0000408
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 27, ffc0 -> ffc1, ack_complete, QR resp = e0644000
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 28, ffc1 -> ffc0, ack_pending , QR req, fffff000040c
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 28, ffc0 -> ffc1, ack_complete, QR resp = 08004601
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 29, ffc1 -> ffc0, ack_pending , QR req, fffff0000410
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 29, ffc0 -> ffc1, ack_complete, QR resp = 044684e4
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 2a, ffc1 -> ffc0, ack_pending , QR req, fffff0000414
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 2a, ffc0 -> ffc1, ack_complete, QR resp = 0006e69e
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 2b, ffc1 -> ffc0, ack_pending , QR req, fffff0000418
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 2b, ffc0 -> ffc1, ack_complete, QR resp = 03080046
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 2c, ffc1 -> ffc0, ack_pending , QR req, fffff000041c
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 2c, ffc0 -> ffc1, ack_complete, QR resp = 8100000a
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 2d, ffc1 -> ffc0, ack_pending , QR req, fffff0000420
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 2d, ffc0 -> ffc1, ack_complete, QR resp = 173800ec
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 2e, ffc1 -> ffc0, ack_pending , QR req, fffff0000424
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 2e, ffc0 -> ffc1, ack_complete, QR resp = 8100000c
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 2f, ffc1 -> ffc0, ack_pending , QR req, fffff0000428
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 2f, ffc0 -> ffc1, ack_complete, QR resp = 0c0083c0
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 30, ffc1 -> ffc0, ack_pending , QR req, fffff000042c
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 30, ffc0 -> ffc1, ack_complete, QR resp = d1000001
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 31, ffc1 -> ffc0, ack_pending , QR req, fffff0000430
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 31, ffc0 -> ffc1, ack_complete, QR resp = 0004c8f3
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 32, ffc1 -> ffc0, ack_pending , QR req, fffff0000434
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 32, ffc0 -> ffc1, ack_complete, QR resp = 1200a02d
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 33, ffc1 -> ffc0, ack_pending , QR req, fffff0000438
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 33, ffc0 -> ffc1, ack_complete, QR resp = 13010001
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 34, ffc1 -> ffc0, ack_pending , QR req, fffff000043c
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 34, ffc0 -> ffc1, ack_complete, QR resp = 173800b8
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 35, ffc1 -> ffc0, ack_pending , QR req, fffff0000440
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 35, ffc0 -> ffc1, ack_complete, QR resp = 8100000b
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 36, ffc1 -> ffc0, ack_pending , QR req, fffff000046c
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 36, ffc0 -> ffc1, ack_complete, QR resp = 000563c0
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 37, ffc1 -> ffc0, ack_pending , QR req, fffff0000470
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 37, ffc0 -> ffc1, ack_complete, QR resp = 00000000
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 38, ffc1 -> ffc0, ack_pending , QR req, fffff0000474
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 38, ffc0 -> ffc1, ack_complete, QR resp = 00000000
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 39, ffc1 -> ffc0, ack_pending , QR req, fffff0000478
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 39, ffc0 -> ffc1, ack_complete, QR resp = 44562d56
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 3a, ffc1 -> ffc0, ack_pending , QR req, fffff000047c
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 3a, ffc0 -> ffc1, ack_complete, QR resp = 43520000
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 3b, ffc1 -> ffc0, ack_pending , QR req, fffff0000480
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 3b, ffc0 -> ffc1, ack_complete, QR resp = 00000000
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 3c, ffc1 -> ffc0, ack_pending , QR req, fffff0000454
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 3c, ffc0 -> ffc1, ack_complete, QR resp = 0005d547
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 3d, ffc1 -> ffc0, ack_pending , QR req, fffff0000458
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 3d, ffc0 -> ffc1, ack_complete, QR resp = 00000000
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 3e, ffc1 -> ffc0, ack_pending , QR req, fffff000045c
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 3e, ffc0 -> ffc1, ack_complete, QR resp = 00000000
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 3f, ffc1 -> ffc0, ack_pending , QR req, fffff0000460
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 3f, ffc0 -> ffc1, ack_complete, QR resp = 4443522d
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 00, ffc1 -> ffc0, ack_pending , QR req, fffff0000464
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 00, ffc0 -> ffc1, ack_complete, QR resp = 54525634
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 01, ffc1 -> ffc0, ack_pending , QR req, fffff0000468
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 01, ffc0 -> ffc1, ack_complete, QR resp = 36300000
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 02, ffc1 -> ffc0, ack_pending , QR req, fffff0000444
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 02, ffc0 -> ffc1, ack_complete, QR resp = 00039e26
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 03, ffc1 -> ffc0, ack_pending , QR req, fffff0000448
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 03, ffc0 -> ffc1, ack_complete, QR resp = 00000000
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 04, ffc1 -> ffc0, ack_pending , QR req, fffff000044c
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 04, ffc0 -> ffc1, ack_complete, QR resp = 00000000
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 05, ffc1 -> ffc0, ack_pending , QR req, fffff0000450
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 05, ffc0 -> ffc1, ack_complete, QR resp = 536f6e79
Apr 29 06:46:46 coyote klogd: firewire_core: created device fw1: GUID 08004601044684e4, S100
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 06, ffc1 -> ffc0, ack_complete, BW req, fffff0000b00 8,0
Apr 29 06:46:46 coyote klogd: firewire_ohci: AR spd 0 tl 06, ffc0 -> ffc1, ack_pending , BW req, fffff0000d00 8,0
Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 06, ffc1 -> ffc0, ack_complete, W resp
Apr 29 06:46:48 coyote klogd: firewire_core: giving up on config rom for node id ffc0
Apr 29 06:46:59 coyote klogd: firewire_ohci: AR evt_bus_reset, generation 16
Apr 29 06:46:59 coyote klogd: firewire_ohci: 1 selfIDs, generation 16, local node ID ffc0
Apr 29 06:46:59 coyote klogd: firewire_ohci: selfID 0: 807f8c52, phy 0 [--.] S400 gc=63 -3W Lci

> 
> > Repeat, occasionally fw1 is used, for every time I plug the cable in.
> 
> "is used" means "works"?

Only for kino.
 
> > Nothing is logged when the cable is unplugged.
> > 
> > Also I see in the docs that raw1394 has been removed, so how are we to
> > access our movie cameras now?
> 
> Applications are supposed to use libraw1394, and that one has support
> for the new stack.

Since the firewire stack was redone, what, 2 or 3 years ago, I would now 
assume that applications requesting the raw1394 facilities would be 
transparently handed off to libraw1394 by now.
 
> > Thanks for any hints.
> 
> Regards,
> Clemens

Thank you for the reply, Clemens.  I am hoping the above snip from 
messages discloses a fixable error or regression if it is a regression.

Attempting to launch 'dvgrab-3.2 -i' also fails, with this message on the 
console:
[root@coyote ~]# dvgrab -i
raw1394 - failed to get handle: No such file or directory.

And:
[root@coyote ~]# locate raw1394
/etc/makedev.d/libraw1394.conf
/usr/lib/libraw1394.so.11
/usr/lib/libraw1394.so.11.0.1
/usr/lib/libraw1394.so.8
/usr/lib/libraw1394.so.8.2.0
/usr/share/doc/libraw1394-utils-2.0.5
/usr/share/doc/libraw1394-utils-2.0.5/AUTHORS
/usr/share/doc/libraw1394-utils-2.0.5/README

So it would appear that libraw1394 is present.
The .conf file listed above seems odd though, so here it is:
# Device nodes used by libraw1394 (http://sourceforge.net/projects/libraw1394/)
# This file last updated 30 August 2001.
c $ROOT                171   0  1   1 raw1394
c $ROOT                172   0  1   1 video1394

Last updated 10 years ago?  That does not pass the smell test. :)

Thanks Clemens.

-- 
Cheers, Gene
"There are four boxes to be used in defense of liberty:
 soap, ballot, jury, and ammo. Please use in that order."
-Ed Howdershelt (Author)
Bond reflected that good Americans were fine people and that most of them
seemed to come from Texas.
		-- Ian Fleming, "Casino Royale"



