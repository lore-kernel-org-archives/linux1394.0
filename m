Message-ID: <4BF93F10.5070903@s5r6.in-berlin.de>
Date: Sun, 23 May 2010 16:43:28 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Removal schedule of the ieee1394 kernel drivers
References: <201005231157.o4NBvdtc023416@mercury.physics.adelaide.edu.au>
In-Reply-To: <201005231157.o4NBvdtc023416@mercury.physics.adelaide.edu.au>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: linux1394-devel@lists.sourceforge.net

Jonathan Woithe wrote:
(I wrote)
>> [The big issue with FFADO is that there are still too many variables in
>> the equation/ too many weak links in the chain of which each one can
>> destroy reliability, and it is often hard or impossible to tell which
>> one it was.
>=20
> This appears to be true, although quite a few of these "weak links" are in
> fact hardware related issues. :-(

True, but I was also thinking about badly behaving kernel subsystems,
e.g. WLAN or graphics drivers.

>> Last time I checked, FFADO was unusable on a stock Linux

(I have to qualify "last time" as already a few months ago, I think.)

> <shrug> I guess it depends what is meant by "stock Linux".  To me this me=
ans
> lernel.org tarballs.

Yes, mainline kernels was what I mostly meant.

> I don't think I've run ffado on anything except these
> kernels, at least over the last 12-18 months.  True, I compile it as a "l=
ow
> latency desktop", but it's still stock Linux IMHO.

Oh, good to hear that -rt kernels aren't that hard of a requirement
anymore.  Also, after a long while I tried FFADO again yesterday and
today, now on 2.6.34, it works quite well.  Back then, I had frequent
audible gaps in playback from xine-lib, and when I moved or resized
windows, xruns occurred or jackd died.  Not anymore; there are still
annoying audible gaps from xine-lib but not as frequent, and apparently
no such gaps from audacious, mplayer, or vlc.  Seems to be a xine-lib
bug then.  (Another small annoyance which still persists is the need to
switch off ntpd when running FFADO.  My RTC is so bad that ntpd jumps
more than 2 seconds forward every 15 minutes, causing ffado-backed jackd
to die.  FFADO ticket 242.)

So, it is not at all unusable for me anymore.  For my simple need of
stereo output, it is still not as robust and easily usable as plain
ALSA, but it seems to work well enough that I shall no longer excuse
myself from eating our own dogfood now. :-)

[Juju as default, linux1394 installed as a user-configurable fallback]
>> So how do we get such a generation of distributions?  Clearly only if we
>> very clearly communicate that the ieee1394 stack is going to be removed
>> _at a defined point in time_, and that now is the time to ship the
>> firewire stack as the default.
>=20
> No arguments with me on this one.  Obviously for this to occur we need to
> work out which kernel the next round of distros will be based on and make
> sure the old stack isn't removed before then.
[...]
> All I'm doing here is questioning whether 2.6.36 is too early
> for the removal to happen.  IMHO 2.6.37 is probably the earliest it should
> happen for reasons outlined previously.

Hard to tell.  I on the other hand am a bit worried that 2.6.37
(probably to be released in Q1/2011) sets it too far off.

Setting the removal to a point in time (11/2010 or whatever) instead of
a kernel version would be another option but could make things even more
difficult to handle.

>> (Sure, the removal cannot be done without a prior announced schedule
>> with suitable lead time.)
>=20
> So given this is 2.6.36 too early for the removal to take place?  I think=
 it
> is.  If we can get the removal schedule into 2.6.35 then 2.6.37 is probab=
ly
> a realistic starting point as to when the removal can be targetted.

At least, the announcement of the removal schedule wouldn't be the
release of 2.6.35 but that of whichever 2.6.35-rcX or, in fact, my pull
request before the respective -rcX.

Two other points worth keeping in mind are:

1. FFADO i.e. FireWire audio is not the only usage area of
FireWire-on-Linux.  For FireWire storage, professional FireWire video,
and consumer FireWire video, the new stack brings very noticeable and
important improvements that have been on the wish list for literally
years already.

In fact, it seems the new stack even brings some improvements over the
old one even for FFADO already:
  - in-kernel workaround for cycle timer hardware bugs,
  - I and somebody else cannot use Agere FW643 with FFADO on ohci1394
    but can on firewire-ohci.
  - Not to mention the old and tired /dev/raw1394 permissions issue
    that is eliminated by the new stack.

2. Having a generation of distributions which provide both stacks (new
one per default) would be very nice to get linux1394-to-juju regressions
diagnosed, debugged, and fixed.  But it is not actually required in many
of such cases. Anecdotal examples are
  - the still unresolved ALi controller related bug.  No need to have
    a user with both stacks; I and possibly somebody at Red Hat has
    such a card.  Besides, a user who cannot compile an own kernel would
    ultimately not be able to help getting a bug like this fixed.
  - the recently resolved bug of a professional DV tape deck not
    being "detected" by the new stack.  Here, the built-in debug
    facility of firewire-ohci allowed me to fix this without a need
    for the user to switch between stacks or compile patched drivers.
    The point that the (Fedora) user was successfully using the tape
    deck with linux1394 modules from a 3rd party repo surely helped
    pointing me into the right direction but was not a major factor
    or required to get this bug diagnosed and fixed.

Generally, we do already have a very broad experience with the new stack
from Fedora's juju deployment alone.  The fact that Fedora is backed by
a number of Linux developers and has a client=E8le from which come
excellent bug reports in comparison to many other distro user
communities helped a lot with that.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- -=3D-=3D =3D-=3D=3D=3D
http://arcgraph.de/sr/



