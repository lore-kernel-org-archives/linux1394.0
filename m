Message-ID: <47B73EFD.5070508@s5r6.in-berlin.de>
Date: Sat, 16 Feb 2008 20:52:29 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: SBP-2 Protocol Testing
References: <1203189787.8658.4.camel@home-desk>
In-Reply-To: <1203189787.8658.4.camel@home-desk>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Sean Bruno <sean.bruno@dsl-only.net>
Cc: linux1394-devel@lists.sourceforge.net

Sean Bruno wrote:
> I'm starting to get a handle on SBP-2 over in FreeBSD land while I
> repair and cleanup the SBP-2 target implementation that they maintain.
> 
> I would like to flush out a SBP-2 target protocol tester for my
> purposes, and thought it would make a decent project for other
> developers and perhaps end users to figure out what is broken on their
> various SBP-2 targets.
> 
> Where in the driver code is the most appropriate place to start?  Or is
> this better handled in user space?

You obviously want an SBP-2 initiator.  And if you want to test actual
I/O, you want SCSI command set drivers on top of it.  In Linux land, two
SBP-2 initiator drivers exist which are very similar to each other (both
kernelspace), a kernelspace SCSI core, a few kernelspace SCSI command
set drivers (sd, sr, st, ch) and a few userspace SCSI command set
drivers (sg_utils, cdrecord, and so on).

Of course having everything in userspace would be nicer for your
purposes, but the codebase isn't there.

I don't know if SBP-2 initiators in userspace exist on any other
platform.  It can be done though... with a lot of effort.  An extreme
effort in fact if you add the higher SCSI layers.

The last sentence goes for SBP-2 targets as well.  There exist two SCSI
target frameworks for Linux now, one in mainline, called stgt, another
competing one outside of mainline, called scst.  Using such a framework
would free an author of an SBP-2 target from most of the generic and
high-level SCSI bits and pieces and get him a much wider used and
debugged SCSI superstructure.  Does FreeBSD have general SCSI target
support and is their SBP-2 target driver using it?
-- 
Stefan Richter
-=====-==--- --=- =----
http://arcgraph.de/sr/



