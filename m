Date: Tue, 28 Aug 2007 09:48:12 -0700
From: Andrew Burgess <aab@cichlid.com>
Message-Id: <200708281648.l7SGmCaL018619@cichlid.com>
Subject: Re: Firewire lockup on 2.6.22.3 in SMP but not UP, old drivers
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

>>   Aug 27 19:39:21 cichlid kernel: firewire_core: phy config: card 0, new root=ffc1, gap_count=5
>>   Aug 27 19:39:21 cichlid kernel: ieee1394: raw1394: /dev/raw1394 device initialized

>In a dual stack setup, take care which low-level driver is currently
>active --- firewire-ohci or ohci1394 --- and whether your application
>accesses the patched or stock libraw1394.

Gahh. You're right. Even though I rmmod the old and modprobe
the new I still got some old dragged in...

I didn't blacklist enough modules in modprobe.conf
What's needed to stop any automatic loading is:

  # new drivers
  blacklist firewire-ohci
  blacklist firewire_core
  blacklist firewire_sbp2
  # old naming scheme?
  blacklist fw-ohci
  # old drivers
  blacklist raw1394
  blacklist ieee1394
  blacklist ohci1394

Now I get:

  Aug 28 09:25:39 cichlid kernel: firewire_ohci: Added fw-ohci device 0000:00:07.0, OHCI version 1.0
  Aug 28 09:25:40 cichlid kernel: firewire_core: created new fw device fw0 (0 config rom retries)
  Aug 28 09:25:40 cichlid kernel: firewire_core: created new fw device fw1 (0 config rom retries)
  Aug 28 09:25:40 cichlid kernel: firewire_core: phy config: card 0, new root=ffc1, gap_count=5

>The libraw1394 firewire-core interface should be changed to coexist with
>the raw1394 interface rather than disabling it, to eliminate the latter
>issue.

I'm using LD_PRELOAD for that and it seems to be working.
With the new drivers, running

  LD_PRELOAD=/src/firewire/libraw1394/libraw1394/juju/.libs/libraw1394.so.8.2.0 plugreport

prints nothing. But just running plugreport, which would then be getting the old library, gives:

  raw1394 - couldn't get handle: No such file or directory
  This error usually means that the raw1394 driver is not loaded or that /dev/raw1394 does not exist.

Which I presume is expected behavior.

Is it worth my looking into why plugreport doesn't work or is that expected?
Otherwise I'll get 6200ch to work.

Thanks once again!
Andrew

PS

For anyone else going down this path, here is a little LD_PRELOAD tutorial:

athlon:tools > ldd $(which plugreport)
	libiec61883.so.0 => /usr/lib64/libiec61883.so.0 (0x0000003141a00000)
	libraw1394.so.8 => /usr/lib64/libraw1394.so.8 (0x000000313f600000)
	libc.so.6 => /lib64/libc.so.6 (0x0000003c95400000)
	/lib64/ld-linux-x86-64.so.2 (0x0000003c95000000)

athlon:tools > export LD_PRELOAD=/src/firewire/libraw1394/libraw1394/juju/.libs/libraw1394.so.8.2.0 
athlon:tools > ldd $(which plugreport)
        /src/firewire/libraw1394/libraw1394/juju/.libs/libraw1394.so.8.2.0 (0x00002aaaaaaad000)
        libiec61883.so.0 => /usr/lib64/libiec61883.so.0 (0x0000003141a00000)
        libc.so.6 => /lib64/libc.so.6 (0x0000003c95400000)
        /lib64/ld-linux-x86-64.so.2 (0x0000003c95000000)





