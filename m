Message-ID: <44FEDBA2.80806@s5r6.in-berlin.de>
Date: Wed, 06 Sep 2006 16:30:58 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ohci1394: steps to implement suspend/resume
References: <20060627200745.771284000@localhost>	<20060627201539.350588000@localhost>	<44A1AC3D.6080801@s5r6.in-berlin.de>
	<Pine.LNX.4.64.0608250010080.29016@jbgna.fhfr.qr>
In-Reply-To: <Pine.LNX.4.64.0608250010080.29016@jbgna.fhfr.qr>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bernhard Kaindl <bkaindl@ffii.org>
Cc: linux1394-devel@lists.sourceforge.net

Bernhard Kaindl wrote:
[...]
> while I worked on a project to initialize the OHCI1394 controller
> very early during boot. You can find it here:
> 
> http://www.mail-archive.com/kgdb-bugreport@lists.sourceforge.net/msg00239.html
> 
> For this, I looked thru all the ohci1394 initialisation code and ended up
> in trimming down ohci1394.c to the initialisation code only:
> 
> http://www.suse.de/~bk/firewire/ohci1394_earlyinit.diff

I guess you know that Andi Kleen has a patch that lets the regular
ohci1394 driver initialize a bit earlier, right? I take it from the
first link that your cut-down ohci1394_earlyinit module is for an even
earlier initialization of the chip...?

[...a lot of useful info snipped...]

Thanks for bringing suspend/resume support forward. BTW, this and
related issues are tracked at
http://bugzilla.kernel.org/show_bug.cgi?id=7072 . Although there may
actually a whole bundle of related bugs in the 1394 stack; one was
already forked off (bug 7098).

[...AT DMA...]
> This happens on every bus request anyway, and this will happen
> anyway each time when the controller is re-initialized, so it seems
> that the suspend/resume code does not need to worry about asyncronous
> transfer contexts, except maybe to delete them.
> 
> Using that principle, a supend cycle may look (ideally) just like
> a very long bus reset cycle to the higher layers.

That should definitely be the goal, as far as all asynchronous stuff and
bus management is concerned. Maybe nodemgr needs special handling for
that, or maybe even not if the distinction between a simple bus reset
phase and a suspend/resume cycle already vanishes at the ieee1394 core's
low-level interface.

> But there are other types of contexts as well,
> especially ISO transfer requests, which may need more attention:
[...]

Yes, and the tight interfacing of video1394 and dv1394 with ohci1394
will certainly pose further questions. But we could certainly take one
step at a time. As long as we don't introduce severe regressions in
other places, we could certainly submit partial fixes upstream to -mm
for enthusiasts to try out.

> Stefan may have some more detailed knowledge.

Not at all, as far as ohci1394's implementation details or anything iso
related or PCI power management is concerned.

Thanks for the contribution,
-- 
Stefan Richter
-=====-=-==- =--= --==-
http://arcgraph.de/sr/



