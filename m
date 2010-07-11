Message-ID: <4C39C3AB.6020002@s5r6.in-berlin.de>
Date: Sun, 11 Jul 2010 15:14:19 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire-cdev extensions: multi-channel reception
References: <20100511161302.GB11700@redhat.com>	<4BE99E10.9090203@s5r6.in-berlin.de>	<20100511190400.GA17282@redhat.com>	<4BEA5C30.5030202@ladisch.de>	<4BEA6266.7060105@s5r6.in-berlin.de>	<4BF10F08.20204@ladisch.de>	<4C14F345.1030404@s5r6.in-berlin.de>
	<AANLkTikwrZkTe0PGGCFy4c8h-YkZCRo_sIOa5XCdZTrV@mail.gmail.com>
In-Reply-To: <AANLkTikwrZkTe0PGGCFy4c8h-YkZCRo_sIOa5XCdZTrV@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Randy Coulman <rcoulman@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

Randy Coulman wrote on 2010-06-14:
> We (Key Technology) use 1394 for real-time isochronous communications
> between multiple custom hardware devices and a Linux PC.  We are still
> running the old stack on a 2.6.30 kernal at this time.  Fortunately, we
> control the hardware/software installation, so we can use what we know works
> for us.

Later this month I will try to rebase Jay Fenlason's multichannel IR
patch for firewire-core/-ohci from December 11 to current drivers and to
write a libraw1394 backend for it.

> We haven't had time to investigate what it would take to bring our app
> forward to the new stack.  It could be that there is something in the new
> stack that would allow us to do things differently than we do now.  At some
> point, we will need to move forward to the new stack.

Basically, libraw1394 is meant to let libraw1394 based applications run
on the new stack just like on the old stack, unmodified.  Exceptions:

  - The old deprecated first-generation write()/read() raw1394
    isochronous API in libraw1394 v1 that was removed in v2 is not
    available anymore of course.

  - Device file access permissions are potentially different, but this
    is not really a libraw1394 issue.

  - raw1394_update_config_rom() will most certainly remain unimplemented
    in libraw1394's firewire-core backend.

  - raw1394_start_async_send() and raw1394_async_send() will probably
    remain unimplemented too.

  - raw1394_arm_register() affects only the chosen "port" when running
    on the old drivers but all "ports" (cards) when on the new drivers.
    At the moment I don't see a need to do something about that.

  - PHY packet transmission is currently unimplemented, but perhaps we
    are going to add that.

  - Multichannel isochronous reception is so far missing but should
    obviously be added.

  - I at least am reluctant to add workarounds to libraw1394 for
    application bugs (that are regressions when the client application
    is run on the new stack).  For example, there was a case of a
    libraw1394 based utility that tested for failure of a libraw1394
    call not by checking the return value but that of errno.  But
    since that client is Free and open source, we could fix it there
    instead of having to add a bunch of errno initializations to
    libraw1394's firewire-core's backend.

> In some of our systems, we need to support up to 12 simultaneous isochronous
> reception streams.  We haven't found a 1394 card that gives us more than 8
> IR DMA contexts, so for us, multichannel reception is a critical feature.
> Without it, we will be stuck on the old stack indefinitely.

A workaround for that would be to plug 2 or 3 link layer controllers
into the same FireWire bus and spread IR contexts over all of them.  (As
a bonus, packet-per-buffer behavior is then available on each context.)
However, since you and potentially others use multichannel IR for
reception on more channels than a single controller offers, we shall
(try to) add it to the new kernel drivers and their libraw1394 backend.
-- 
Stefan Richter
-=====-==-=- -=== -=-==
http://arcgraph.de/sr/



