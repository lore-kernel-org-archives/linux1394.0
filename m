Date: Wed, 28 Mar 2007 21:54:56 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] Fix start on cycle 0 for IT, implement start on cycle for
	IR.
In-Reply-To: <11751063701023-git-send-email-krh@redhat.com>
Message-ID: <tkrat.94a2754d16ef5b71@s5r6.in-berlin.de>
References: <11751063701023-git-send-email-krh@redhat.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=iso-8859-1; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

I committed the following to linux1394-2.6.git:

Kristian H=F8gsberg (9):
      firewire: Use device->groups for adding device attributes.
      firewire: Remember to set the driver_data pointer when queueing a pac=
ket.
      firewire: Streamline userspace interface structs.
      firewire: Add ioctls to add and remove config rom descriptors.
      firewire: Generalize resource tracking for cdev implementation.
      firewire: Don't set card->irm_node before we have a new valid topolog=
y.
      firewire: Increase the number of config rom retries and the retry del=
ay.
      firewire: Fix the range check for the queue_iso payload pointer.
      firewire: Fix start on cycle 0 for IT, implement start on cycle for I=
R.

 drivers/firewire/fw-card.c        |    2 +-
 drivers/firewire/fw-device-cdev.c |  281 +++++++++++++++++++++++++--------=
----
 drivers/firewire/fw-device-cdev.h |   58 ++++++--
 drivers/firewire/fw-device.c      |   59 +++-----
 drivers/firewire/fw-device.h      |    8 +
 drivers/firewire/fw-ohci.c        |   23 ++--
 drivers/firewire/fw-topology.c    |    7 +-
 7 files changed, 283 insertions(+), 155 deletions(-)

I made a whitespace change to "Add ioctls to add and remove config rom
descriptors." and used the updated range check patch.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D --=3D=3D =3D=3D=3D--
http://arcgraph.de/sr/




