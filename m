Date: Thu, 7 Sep 2006 02:20:35 +0200 (CEST)
From: Bernhard Kaindl <bk@fsfe.org>
Subject: Re: ohci1394: steps to implement suspend/resume
In-Reply-To: <44FEDBA2.80806@s5r6.in-berlin.de>
Message-ID: <Pine.LNX.4.64.0609061801330.32750@ffii.org>
References: <20060627200745.771284000@localhost>
	<20060627201539.350588000@localhost>
	<44A1AC3D.6080801@s5r6.in-berlin.de>
	<Pine.LNX.4.64.0608250010080.29016@jbgna.fhfr.qr>
	<44FEDBA2.80806@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: Bernhard Kaindl <bkaindl@ffii.org>
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, 6 Sep 2006, Stefan Richter wrote:
> Bernhard Kaindl wrote:
> [...]
> > while I worked on a project to initialize the OHCI1394 controller
> > very early during boot. You can find it here:
> > 
> > http://www.mail-archive.com/kgdb-bugreport@lists.sourceforge.net/msg00239.html
[...]
> I guess you know that Andi Kleen has a patch that lets the regular
> ohci1394 driver initialize a bit earlier, right? I take it from the
> first link that your cut-down ohci1394_earlyinit module is for an even
> earlier initialization of the chip...?

Two times yes. Correct, it's done as early as you can map memory, right
after the kernel discovered the BIOS and initialised some very 
early form of memory mapping, long before printk's actually appear
on a VGA console screen:

http://www.suse.de/~bk/firewire/early-init.dmesg

Other than being the project which inroduce me to ohci1394,
it's not of interest to suspend/resume of course.

> [...a lot of useful info snipped...]
> 
> Thanks for bringing suspend/resume support forward. BTW, this and
> related issues are tracked at
> http://bugzilla.kernel.org/show_bug.cgi?id=7072 . Although there may
> actually a whole bundle of related bugs in the 1394 stack; one was
> already forked off (bug 7098).

Thanks, I also prefer bugzilla for tracking bugs as well because then
you have a single place where you have the latest status info.

It's a good idea use this bugzilla entry to link all the different
sources of information together. I have added a link to this thread
to the bug entry.

> [...AT DMA...]
> > Using that principle, a supend cycle may look (ideally) just like
> > a very long bus reset cycle to the higher layers.
> 
> That should definitely be the goal, as far as all asynchronous stuff and
> bus management is concerned. Maybe nodemgr needs special handling for
> that, or maybe even not if the distinction between a simple bus reset
> phase and a suspend/resume cycle already vanishes at the ieee1394 core's
> low-level interface.

My first patch seems to have this effect for async requests already:
When running dvgrab while hibernating, after resume, dvgrab shows me
3 bus reset handler messages and the camcorder control interface works,
so for this part of the application, it just looks like a succession
of bus resets.

But dvgrab does not get DV data after the resume, it looks like as if
the camera would not send the DV data. To make these ISO receive work
again, I have to unload and reaload the ohci1394 module after resume,
so as I expected, for ISO transmit/receive to work after resume,
more needs to be done:

> > But there are other types of contexts as well,
> > especially ISO transfer requests, which may need more attention:
> [...]
> 
> Yes, and the tight interfacing of video1394 and dv1394 with ohci1394
> will certainly pose further questions. But we could certainly take one
> step at a time. As long as we don't introduce severe regressions in
> other places, we could certainly submit partial fixes upstream to -mm
> for enthusiasts to try out.

AFAICS, the next step could be to make ISO transmit/receive work
after resume when the application uses the raw1394 interface which
is now the preferred interface for all applications dealing with
camcorders and I think it's the same for industrial IEEE1394 cameras.

> > Stefan may have some more detailed knowledge.
> 
> Not at all, as far as ohci1394's implementation details or anything iso
> related or PCI power management is concerned.

Maybe someone has a comment on this:

The ohci1394 remove and my suspend code has this call:

       /* Let all other nodes know to ignore us */
       ohci_devctl(ohci->host, RESET_BUS, LONG_RESET_NO_FORCE_ROOT);

Independent on whether I had this line in use, the following
appeared:

To have dvgrab's AVC controls (async requests, it seems) work
after resume without having to force a bus reset by hand, I
added a reset to the end of the resume function:

/* force a reset to integrate the controller into the bus again: */
ohci_devctl(ohci->host, RESET_BUS, SHORT_RESET_FORCE_ROOT);
hpsb_bus_reset(ohci->host);

I tried FORCE_ROOT because I was just guessing.

Simply calling "hpsb_bus_reset(ohci->host)" without setting
the SHORT_RESET_FORCE_ROOT option didn't help, and using
SHORT_RESET_FORCE_ROOT was my first try after reading these
comments in drivers/ieee1394/hosts.h:

enum reset_types {
        /* 166 microsecond reset -- only type of reset available on
           non-1394a capable controllers */
        LONG_RESET,

        /* Short (arbitrated) reset -- only available on 1394a capable
           controllers */
        SHORT_RESET,

        /* Variants that set force_root before issueing the bus reset */
        LONG_RESET_FORCE_ROOT, SHORT_RESET_FORCE_ROOT,

        /* Variants that clear force_root before issueing the bus reset */
        LONG_RESET_NO_FORCE_ROOT, SHORT_RESET_NO_FORCE_ROOT
};

Since the 1394 OHCI spec requires 1394a to be implemented, using
a Short (arbitrated) reset seems to be the way to go, but I am
missing some information on what FORCE_ROOT and NO_NORCE_ROOT mean.

Bernhard



