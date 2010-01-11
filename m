Message-ID: <4B4AE827.8090205@s5r6.in-berlin.de>
Date: Mon, 11 Jan 2010 09:58:15 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: read_cycle_timer backwards for sub-cycle 0000, 0001
References: <alpine.DEB.1.10.0912302251280.19198@org-pc51.fy.chalmers.se>
	<4B3BE2B7.5030301@s5r6.in-berlin.de>
In-Reply-To: <4B3BE2B7.5030301@s5r6.in-berlin.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Pieter Palmers <pieterp@joow.be>

Stefan Richter wrote on 2009-12-31:
> This is consistent with what I heard from Pieter (Cc'd) already:  Some
> controllers do not perform cycle timer register accesses atomically.  In
> these two examples, the controller missed to show that the cycleTimer
> part should already be increased.
>=20
> There is also a second failure mode encountered with other controllers:
> Sometimes the register read returns all zeros.
[...]
> We could note these two known hardware quirks in libraw1394's inline
> function reference documentation.

Or more than that:

As soon as a firewire-cdev client uses the read-cycleTimer ioctl, the
kernel could start a timer loop which continuously takes cycleTimer
samples.  This could be done either always or only if the hardware is
known to be one of the faulty ones.  The loop would be stopped again
once the last client who ever used the ioctl closed its fd.

The ioctl would be modified to check the currently read cycleTimer based
on one or two (?) which were read previously and corrects the current
value accordingly.

With this scheme, only the first ioctl (or first two?) would be
unreliable.  Or we start the timer loop already at open() if the
hardware is known buggy.

Plus, we could modify testlibraw like H=E5kan did.  Then, if we make the
timer loop conditional on known bad controllers, we could ask end users
which report problems that could be time stamp related to run that test
so that we can add new IDs to the driver's controller quirks list.  (As
Jay already suggested, and as is implemented in the sbp2 drivers, we can
also provide a module parameter to activate quirk handling at run-time
as a short-term measure for end users.)

Since we have two not quite unimportant users of this ioctl --- FFADO
and libdc1394 --- it may be worth to move this workaround for hardware
bugs into the kernel.  Opinions?
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- ---=3D -=3D-=3D=3D
http://arcgraph.de/sr/



