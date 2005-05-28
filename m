Message-ID: <46a038f9050528042830d7d535@mail.gmail.com>
From: Martin Langhoff <martin.langhoff@gmail.com>
Reply-To: Martin Langhoff <martin.langhoff@gmail.com>
Subject: PL3507 and testing Al Viro's patch
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat May 28 04:29:01 2005
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I've bought a PL3507-based enclosure, without knowing what I was
getting myself into ;-)

Currently testing different versions of the ieee1394 drivers. With a
vanilla 2.6.11.1 (on an Ubuntu PPC laptop) sbp2 logins would fail
(timeout, error -16) on the initial try, but unplugging and replugging
works, although not every time. Using serialize_io=3D1 and
force_inquiry_hack=3D1 makes it significantly better. When the login
succeeds, the hotplug scripts setup /dev/sda but queries about the
partition fail, and we end up with "device offlined".

I tested 2.6.11.1 with Al Viro's patch (from this thread
http://marc.theaimsgroup.com/?l=3Dlinux1394-devel&m=3D111628295829495&w=3D2
) and things improved a bit. Still failed initially, but on the second
try it would read the disk size more reliably. Still impossible to
read the sda partition table. Ends up with device offlined.

And so I tested with 2.6.11.1 with latest ieee1394 from SVN (the
"trunk" daily (patch-1285 seems to be the patchlevel), using Al Viro's
patch plus an additional patch from Douglas Gilbert. With those
patches, sbp2 kicks in but I never get /dev/sda

Is anyone hacking sbp2 and interested in verbose logs of these
sessions or have any pointers of things to try? Its fun trying to get
this thing to go...

cheers,


martin



