From: Ben Collins <bcollins@debian.org>
Subject: Re: PROBLEM: SBP-2 driver doesn't wait drives to be detected for md driver
Message-ID: <20040812035516.GA18258@phunnypharm.org>
References: <1FC14574-EBB9-11D8-B6C1-000393CEEFF6@lc475.net>
Mime-Version: 1.0
In-Reply-To: <1FC14574-EBB9-11D8-B6C1-000393CEEFF6@lc475.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Aug 11 22:17:07 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Michel DEPEIGE <michel.depeige@lc475.net>
Cc: linux1394-devel@lists.sourceforge.net

> Ok, as you can see, the two drives aren't detected whereas the SBP-2 
> driver is loaded. Therefore the md driver cannot autodetect arrays, 
> because there is not any drive at this point.

It's not as easy as the way a scsi driver works. Where as with SCSI, the
one driver is responsible for detecting the PCI chip, probing it,
setting it up, scanning it for drives, configuring those, and
communicating with the drives.

In SBP-2, you have three layers, in three seperate modules. You have the
PCI host driver, which detects and configures the PCI card, then you
have the IEEE-1394 driver, which then communicates with the host driver
to probe and detect nodes on the bus, which then checks to see if the
nodes require a certain type of protocol. Then comes in SBP-2, which is
basically a layer between IEEE-1394 and SCSI.

To be able to force detecting while stalling the rest of the system, is
a pain in the ass at best, especially across all three modules.

For one, the ieee1394 driver needs to load first. When it does this,
nothing is really connected to the subsystem. No PCI cards, no nodes, no
nothing.

Then the PCI host driver gets loaded (e.g. ohci1394.o), which detects
the chipset and configures it. After that it sends off a bus reset and
it is done with its job.

Once the bus reset completes, ieee1394.o (nodemgr) scans the nodes and
reads their info. It passes things off to the device layer, which then
does callbacks to probe for protocol handlers (sbp2.o in the case of a
drive or cdrom).

Only after SBP-2 detects it does it get into the SCSI layer.

If all of these systems are built-in, there is still no single point of
entry for halting the boot process in order to wait for detecting. The
nodemgr itself is kernel thread, which is what handles detecting the
nodes and binding to a protocol driver.

I guess you could put some non-module code in the add_host stuff so
that it waits on a semaphore until the initial probe is done, but that's
asking for all kinds of deadlocks in cases like a bus reset never
occuring. Yes some other sort of wait call with a timeout would work,
but what's a reasonable timeout and what happens if you have a dozen
cards in the system and they all timeout? You just increased your boot
time by a minute or two.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



