Message-ID: <47539820.7020606@redhat.com>
Date: Mon, 03 Dec 2007 00:46:08 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack), version
	2
References: <47506052.6030400@redhat.com> <4751D4DD.8060205@s5r6.in-berlin.de>
In-Reply-To: <4751D4DD.8060205@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Stefan Richter wrote:
> Jarod Wilson wrote:
>> Here's a fairly massively overhauled ohci 1.0 IR patch for the juju
>> stack, which implements a zero-copy method for delivering the iso packet
>> data to userspace.
> 
> Tested with dvgrab 3.0, kernel 2.6.24-rc3(-linux1394-2.6.git),
> libraw1394 at patchlevel 8085c633bce9fed1a74dd2037d7f3a95f839a4e2, "Set
> handle->iso.packets to NULL after freeing to avoid double-frees."
> 
> On x86-64 with FW323 (OHCI 1.0), all is well.  I can't test an OHCI 1.1
> card on the x86-64 box.
> 
> On i386, this patch lets dvgrab give up shortly after start when
> attempting to grab via OHCI 1.1 cards (TSB82AA2 or VT6307).
> | # dvgrab
> | Found AV/C device with GUID 0x008088030960484b
> | ""     0.00 MB 0 frames
> | Capture Stopped
> | Segmentation fault
> Note that the "Capture Started" message is missing.  The segfault is
> probably unrelated to the issue that capture doesn't start.

As mentioned in a prior email a few minutes ago, new patch forthcoming
after a bit more testing of my own that I believe should remedy the
regression on ohci 1.1 controllers.

> Also on i386, dvgrab successfully grabs via a NEC based OHCI 1.0 CardBus
> card.  Except that it segfaults on exit.  This is the same problem as
> mentioned before for i386 and OHCI 1.1 cards without the patch.  It also
> segfaults when it reaches the point where the first file is closed and a
> new file created; i.e. the file-size autosplit which is per default at
> 1000 MB.  This problem is perhaps the same as the segfault-on-exit
> problem, and I noticed now that it also happens when using the OHCI 1.1
> cards without the patch.

I believe the segfault on exit is fixed in post-3.0 dvgrab cvs, which
carries a fix based on a patch I put into the Fedora dvgrab a little
while back.

https://bugzilla.redhat.com/show_bug.cgi?id=331271

> Lastly, dvgrab behaves with my VT6306(?) CardBus card similarly as you
> described for OHCI 1.0 VT6307:  It starts to capture and the output file
> grows 146 kB big, but then it sits there and doesn't do anything
> anymore.  lspci:
> 06:00.0 FireWire (IEEE 1394): VIA Technologies, Inc. IEEE 1394 Host
> Controller (rev 46)

That's the same name and rev as the PCI card I've visually verified as a
VT6306. Hrm. Not a clue what's up there... However, I think there's
actually at least a slight chance this fix for the OHCI 1.1 regression
might also fix capture on my OHCI 1.0 VT6307's... I'll definitely give
that a look tomorrow too.

- --
Jarod Wilson
jwilson@redhat.com

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (Darwin)

iD8DBQFHU5gftO+bni+75QMRAms3AKDEX4YhXMUNf68yH2zlxWYqAULxIwCgx465
oweNuitIIucyAol2JYzmIdc=
=iu3K
-----END PGP SIGNATURE-----



