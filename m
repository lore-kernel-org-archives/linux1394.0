Date: Thu, 20 Jan 2011 15:07:57 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [Bug 26902] Firewire/V4L Losing Nodes
Message-ID: <20110120150757.3d1cbd01@stein>
In-Reply-To: <201101201338.p0KDc0LY019408@demeter2.kernel.org>
References: <bug-26902-4803@https.bugzilla.kernel.org/>
	<201101201338.p0KDc0LY019408@demeter2.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list.

On Jan 20 bugzilla-daemon@bugzilla.kernel.org wrote:
> https://bugzilla.kernel.org/show_bug.cgi?id=26902
> 
> --- Comment #8 from Stefan Richter <stefanr@s5r6.in-berlin.de>  2011-01-20 13:37:57 ---
> Created an attachment (id=44472)
>  --> (https://bugzilla.kernel.org/attachment.cgi?id=44472)
> fw1 - parsed config ROM

In reply to comment 7:
> > Created an attachment (id=44222)
>  --> (https://bugzilla.kernel.org/attachment.cgi?id=44222)
> >  --> (https://bugzilla.kernel.org/attachment.cgi?id=44222)
> > fw1
> 
> Thanks.  I attach a clear-text representation of it for reference.
> 
> > Yes, the firewire device is self-powered.  However, I removed a hard
> > drive just to make sure I am not drawing too much power.
> 
> It's not only an issue to stay within a global budget, but also an issue of not
> stressing specific rails too much.  Does your graphics card have an own power
> connection to the PSU?  Is it a value PSU or high-quality PSU?  (I.e. what
> might be the margin between power rating on the sticker and actual
> performance?)  Value mainboard or HQ mainboard?  (There is also the potential
> issue of aging of power electronics components.)
> 
> > 'powertop' does should that the ivtv module is consistently using power even
> > though that tuner is not recording.  That is part of V4L, so that could also
> > explain the idea of increased power usage from the newer V4L.
> 
> A valid comment, although powertop only watches CPU utilization and has of
> course no knowledge about power draw of any of the other components of the
> system.
> 
> > I took out a hard drive and I am still having the same problem though.
> 
> Peak power draw of HDDs is when they spin up.
> 
> > The config_rom is attached as requested.
> 
> Thanks.  This device flags itself as Cycle Master capable, 1394a-2000
> Isochronous Resource Manager capable, and even Bus Manager capable.  The former
> two properties rule out that there could be an issue with firewire-core
> attempting to wrestle the root node position from the set top box.  (I wanted
> to see this because in the past we had issues with 1394-1995 Isochronous
> Resource Manager implementations in camcorder firmwares, and these issues
> looked deceptively similar to hardware faults or were even coupled with silicon
> bugs in the camcorder.)  IOW this reinforces the likelihood that an electrical
> problem is the cause, rather than a FireWire driver or firmware problem.
> 
-- 
Stefan Richter
-=====-==-== ---= =-=--
http://arcgraph.de/sr/



