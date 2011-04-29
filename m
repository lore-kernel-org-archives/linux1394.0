Message-ID: <4DBA61E6.6030206@ladisch.de>
Date: Fri, 29 Apr 2011 08:59:50 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: firewire question, kernel-2.6.38.4
References: <201104281025.37767.gene.heskett@gmail.com>
In-Reply-To: <201104281025.37767.gene.heskett@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Gene Heskett <gene.heskett@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

(redirected from lkml to linux1394-devel)

Gene Heskett wrote:
> Greetings all;
> 
> Does kernel-2.6.38.4 have a firewire problem?

Does this question imply that some earlier kernel works for you?

> I get, when I plug the cable in and turn on my movie camera, this in the 
> messages log:
> 
> Apr 27 23:20:21 coyote klogd: firewire_core: skipped bus generations, destroying all nodes

The "skipped bus generations" happens when there are multiple bus resets
in succession.  In theory, the devices are supposed to have a debouncing
circuit to avoid this, but in practice, old ones don't have one, or your
cable's connector may be flaky.

Bus resets happen when devices are being (un)plugged or when some
configuration settings change; they are not really a problem if the bus
eventually settles down.

> Apr 27 23:20:22 coyote klogd: firewire_core: rediscovered device fw0

/dev/fw0 is the FireWire controller itself.

> Apr 27 23:20:22 coyote klogd: firewire_core: phy config: card 0, new root=ffc1, gap_count=5
> Apr 27 23:20:22 coyote klogd: firewire_core: skipped bus generations, destroying all nodes
> Apr 27 23:20:22 coyote klogd: firewire_core: rediscovered device fw0

More bus resets.

> Apr 27 23:20:22 coyote klogd: firewire_core: created device fw1: GUID 08004601044684e4, S100

This is your camera (080046 = Sony).

This message implies that the PC was able to read at least some of the
device's registers, ...

> Apr 27 23:20:25 coyote klogd: firewire_core: giving up on config rom for node id ffc0

... but not all of them.

Please enable some debugging by executing
  echo 3 > /sys/module/firewire_ohci/parameters/debug
and try plugging it in again; this will result in many more messages.

> Repeat, occasionally fw1 is used, for every time I plug the cable in.

"is used" means "works"?

> Nothing is logged when the cable is unplugged.
> 
> Also I see in the docs that raw1394 has been removed, so how are we to 
> access our movie cameras now?

Applications are supposed to use libraw1394, and that one has support
for the new stack.

> Thanks for any hints.


Regards,
Clemens



