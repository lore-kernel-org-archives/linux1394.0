Subject: Re: Another must-fix: sbp2 and firewire hard disk crashes hard.
From: Torrey Hoffman <thoffman@arnor.net>
In-Reply-To: <20030605175412.GF625@phunnypharm.org>
References: <1054770509.1198.79.camel@torrey.et.myrio.com>
	 <3EDE870C.1EFA566C@digeo.com>
	 <1054838369.1737.11.camel@torrey.et.myrio.com>
	 <20030605175412.GF625@phunnypharm.org>
Message-Id: <1054851051.1901.27.camel@torrey.et.myrio.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun  5 15:12:02 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Andrew Morton <akpm@digeo.com>, linux firewire devel <linux1394-devel@lists.sourceforge.net>

Here's some more test results.

I haven't recompiled with slab debugging turned off yet.  Despite the
slab error in my last mail, mounting and accessing partitions on the
drive seems to work.  This is progress...

However, I've discovered that the script to rescan the firewire / scsi
bus doesn't work.  I can't remember where I got it, but I downloaded it
only a month or two ago, and saved it as "/sbin/rescan-firewire" (I
don't have any other scsi stuff, just the external IDE-to-firewire
boxes).

The script starts like this:
#!/bin/bash
# Skript to rescan SCSI bus, using the 
# scsi add-single-device mechanism
# (w) 98/03/19 Kurt Garloff <kurt@garloff.de> (c) GNU GPL
...

It seems to consist mainly of grepping and echo'ing add-single-device
and remove-single-device commands to /proc/scsi/scsi.

It used to work for me under 2.4.xx, but seems to do nothing at all
under 2.5.70-bk9 (+ Andrew's patch which limits stack trace dumps.)

Here was my test scenario.

I have a PIII-733, Red Hat 9.0 with updates, with a VIA chipset PCI
firewire card with three ports.  I have two different IDE-to-firewire
adapters plugged in.

If I boot my system with both of them powered up and plugged in, only
one of them, with an old Fujitsu drive is seen by the SBP2 driver.  The
other, which has a Maxtor drive installed, is invisible.  The
"rescan-firewire" script does nothing.  At this point the Fujitsu drive
can be accessed and seems to work fine.

Now if I turn off or unplug the enclosure with the Fujitsu drive,
"rescan-firewire" doesn't notice that it's gone.  If I try to access the
drive after that of course I get all sorts of errors.

If I reboot at that point, then the other enclosure (which has been
turned on and plugged in the whole time) becomes visible, and I can
access that drive (the Maxtor) without problems.

Then if I turn the enclosure with the Fujitsu drive back on,
"rescan-firewire" doesn't see it.

In short: it seems like the "rescan-firewire" script does nothing at
all, and the sbp2 driver doesn't notice that drives have been plugged in
or unplugged until it tries to access a drive it thinks is there but
isn't.  (Even after that, the "rescan" script doesn't see any changes).

I'm going to recompile without the slab debugging now and see if
anything changes.

Torrey Hoffman
thoffman@arnor.net







