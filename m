Subject: Re: SBP-2 Protocol Testing
From: Sean Bruno <sean.bruno@dsl-only.net>
In-Reply-To: <47B73EFD.5070508@s5r6.in-berlin.de>
References: <1203189787.8658.4.camel@home-desk>
	<47B73EFD.5070508@s5r6.in-berlin.de>
Date: Sat, 16 Feb 2008 12:07:05 -0800
Message-Id: <1203192425.8658.9.camel@home-desk>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net


On Sat, 2008-02-16 at 20:52 +0100, Stefan Richter wrote:
> Sean Bruno wrote:
> > I'm starting to get a handle on SBP-2 over in FreeBSD land while I
> > repair and cleanup the SBP-2 target implementation that they maintain.
> > 
> > I would like to flush out a SBP-2 target protocol tester for my
> > purposes, and thought it would make a decent project for other
> > developers and perhaps end users to figure out what is broken on their
> > various SBP-2 targets.
> > 
> > Where in the driver code is the most appropriate place to start?  Or is
> > this better handled in user space?
> 
> You obviously want an SBP-2 initiator.  And if you want to test actual
> I/O, you want SCSI command set drivers on top of it.  In Linux land, two
> SBP-2 initiator drivers exist which are very similar to each other (both
> kernelspace), a kernelspace SCSI core, a few kernelspace SCSI command
> set drivers (sd, sr, st, ch) and a few userspace SCSI command set
> drivers (sg_utils, cdrecord, and so on).
> 
> Of course having everything in userspace would be nicer for your
> purposes, but the codebase isn't there.
> 
> I don't know if SBP-2 initiators in userspace exist on any other
> platform.  It can be done though... with a lot of effort.  An extreme
> effort in fact if you add the higher SCSI layers.
> 
Hmm...Ok then, it sounds like kernel-space it is.  Maybe a "#define
SBP-2-analyzer" in the sbp-2 initiator?  

> The last sentence goes for SBP-2 targets as well.  There exist two SCSI
> target frameworks for Linux now, one in mainline, called stgt, another
> competing one outside of mainline, called scst.  Using such a framework
> would free an author of an SBP-2 target from most of the generic and
> high-level SCSI bits and pieces and get him a much wider used and
> debugged SCSI superstructure.  Does FreeBSD have general SCSI target
> support and is their SBP-2 target driver using it?

FreeBSD uses CAM for all of it's SCSI-ish stuff.  So, most of the SCSI
messaging is abstracted away from the targets and initiator code.

The SCSI targets are required to do the appropriate SAM-2/3 responses
and actions, but the actual send/recieve of most messaging is just
handled.  Kind of nice actually.

The end result, I would hope, would be something that developers and
end-users could use to figure out what is broken in their target's
protocol implementation and allow us to work around it(or tell them to
buy a new target!).

Sean 




