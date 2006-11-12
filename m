Date: Sat, 11 Nov 2006 21:28:12 -0500
From: Bill Fink <billfink@mindspring.com>
Subject: Re: [RFC PATCH] ieee1394: dv1394: schedule for feature removal
Message-Id: <20061111212812.c713faea.billfink@mindspring.com>
In-Reply-To: <45565C0C.6010308@s5r6.in-berlin.de>
References: <4551ECE4.2050003@s5r6.in-berlin.de>
	<1163048592.7847.16.camel@pisces.mit.edu>
	<200611092127.25974.dan@dennedy.org>
	<tkrat.fe6766440b4428cf@s5r6.in-berlin.de>
	<tkrat.9b55ae301e031dec@s5r6.in-berlin.de>
	<20061111141533.78f0bf5a.billfink@mindspring.com>
	<45563E5D.7030707@s5r6.in-berlin.de>
	<20061111170556.b1964599.billfink@mindspring.com>
	<20061111171745.5d311b31.billfink@mindspring.com>
	<45565C0C.6010308@s5r6.in-berlin.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, David Moore <dcm@mit.edu>, Damien Douxchamps <damien@douxchamps.net>, Dan Dennedy <dan@dennedy.org>

On Sun, 12 Nov 2006, Stefan Richter wrote:

> Bill Fink wrote:
> >> I don't remember all the gory internal details anymore.  Basically
> >> xine acceses /dev/dv1394/0 directly as follows:
> >>
> >> 	xine -p /dev/dv1394/0#demux:rawdv
> >>
> >> I believe the code it uses may be part of the libffmpeg project,
> >> which is used by a fair number of audio/video apps.
> 
> OK, so dvgrab could be used as a drop-in replacement, although this
> setup adds a few prerequisites to userspace of course.

I didn't follow this logic.  I consider the dvgrab piped into xine
a real kludge, even if it worked right.  The direct access of dv1394
is much more straightforward, and would most likely support more
functionality, now and in the future, such as possibly a DVR
capability.

Now if someone reworks libffmpeg (if I'm right about that) to use
the new rawiso interface, then of course that would be fine.  I am
not an expert in that area though so I don't know whether that's a
relatively minor mod or a major change.

> > P.S.  The last time I tried the pipe of dvgrab to xine trick, it either
> >       didn't work at all or the display would freeze after a short
> >       while.  Having xine access dv1394 directly worked much better.
> 
> Do you remember which kernel interface you used then? dvgrab1 + dv1394,
> dvgrab1 + the obsolete iso API of libraw1394, or dvgrab2 +
> libiec61883/rawiso? In any case, I'm afraid the latter received far less
> field testing than dv1394 so far.

No I don't remember anymore.  That was a while back now with a 2.4.20
kernel I believe.  If I get some spare cycles I can try it again with
the 2.6.15 kernel I'm running now.  But I'm super busy for the next
week helping people with Super Computing 06 demos, so most likely I
won't be able to try until after that.

> [BTW I don't want to push things out of the kernel for the fun of it.
> It's just that dv1394 has its price in the maintenance and support
> departments. For example, the less of a variety of internal interfaces
> we have in the driver stack, the better the chance that one day users
> may eject FireWire CardBus cards without crashing Linux. But of course
> as long as the userspace replacements aren't ready (or are they now?),
> we can't rip out the old stuff.]

I agree with your goal, but hopefully this can be done without
breaking apps unnecessarily.  Even with the OSS to ALSA evolution.
ALSA still provides an OSS emulation interface.

						-Bill



