From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200609050052.k850qXOx020656@auster.physics.adelaide.edu.au>
Subject: Re: [Bug 6290] Re: use /dev/video1394, not /dev/raw1394
Date: Tue, 5 Sep 2006 10:22:33 +0930 (CST)
In-Reply-To: <mailman.33.1157396555.8760.linux1394-devel@lists.sourceforge.net>
	from "linux1394-devel-request@lists.sourceforge.net" at Sep 04,
	2006 12:02:35 PM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: stefanr@s5r6.in-berlin.de, dan@dennedy.org, Jonathan Woithe <jwoithe@localhost>

It has been written:
> > Here is what the pro audio community is doing to accomodate it:
> > http://realtime-lsm.cvs.sourceforge.net/realtime-lsm/realtime-lsm/
> 
> ...what we would like to have for raw1394 would be a
> CAP_HARMLESS_1394_OPS and an interface like realtime-lsm which grants this
> capability to selected non-root users or groups...?

While realtime-lsm still has some strong supporters within the audio
community, the kernel guys have instead settled on the "realtime resource
limits" approach, added in 2.6.12.  These resource limits operate in
the same way as all the others (eg: coredumpsize) and can be set to allow
a userspace application to request elevated scheduling priorities and
policies.  For audio applications this usually boils down to requesting
the SCHED_FIFO policy with an elevated priority for carefully chosen
threads.

I am not sure whether official PAM and login packages have been updated to
give access to the new resource limits, but patches are around.  One
presumes this support will be added in due course.  Another (arguably safer)
alternative is to use a wrapper like set_rlimits(*) which grant these
elevated priorities on a per-application basis for selected users/groups.

Given that realtime-lsm was not merged into mainline I would be surprised if
another framework like it would make it in either.  Maybe a solution based
on resource limits would be seen as more acceptable?  Even then though I
would expect it to have to be more generalised than being specifically for
the ieee1394 subsystem.  What makes it difficult is that the issues *are*
more or less ieee1394 specific.

Having said that I think the IDE kernel subsystem had/has similar issues in
that they want to restrict the use of certain dangerous commands; the
problem is that some of the dangerous commands are mandatory in some
slightly useful contexts - like burning CDs and DVDs for example, as they
discovered when they tried blocking them in (from memory) 2.6.8.

Note that these are only my random thoughts; I don't speak for any of the
relevant maintainers and aren't even across all the issues this discussion
is attempting to resolve.

Regards
  jonathan

(*) see "Linux" section at http://www.physics.adelaide.edu.au/~jwoithe/



