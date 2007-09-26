Date: Wed, 26 Sep 2007 21:42:30 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: What's in linux1394-2.6.git
Message-ID: <tkrat.37c4d4be47f119fa@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=iso-8859-1; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux-kernel@vger.kernel.org
Cc: linux1394-devel@lists.sourceforge.net

I heard that project tree maintainers are encouraged to post merge plans
in time, so I'm going to do so now too.  Although this time there isn't
much in store for drivers/{ieee1394,firewire} for the merge window
because we all got sidetracked lately...  It's basically bugfixes which
I felt were too late for 2.6.23.


To be merged:

Jean Delvare (1):
      ieee1394: pcilynx: I2C cleanups

Satyam Sharma (1):
      ieee1394: Fix kthread stopping in nodemgr_host_thread

Stefan Richter (18):
      ieee1394: eth1394: superfluous local variable
      ieee1394: eth1394: fix lock imbalance
      ieee1394: pcilynx: superfluous local variables
      ieee1394: sbp2: fix unsafe iteration over list of devices
      firewire: optimize fw_core_add_address_handler
      firewire: fw-core: local variable shadows a global one
      firewire: fw-sbp2: always enable IRQs before calling command ORB call=
back
      firewire: fw-sbp2: add support for multiple logical units per target
      firewire: fw-sbp2: expose module parameter for workarounds
      firewire: fw-sbp2: use an own workqueue (fix system responsiveness)
      firewire: fw-ohci: enforce read order for selfID generation
      firewire: fw-ohci: fix includes
      firewire: fw-ohci: reorder includes
      firewire: fw-ohci: log posted write errors
      firewire: fw-ohci: missing dma_unmap_single
      firewire: fw-ohci: check for misconfigured bus (phyID =3D=3D 63)
      ieee1394: nodemgr: fix leak of struct csr1212_keyval
      ieee1394: csr1212: proper refcounting


On hold for debugging:

Kristian H=F8gsberg (1):
      firewire: Fix pci resume to not pass in a __be32 config rom.

--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D =3D--=3D =3D=3D-=3D-
http://arcgraph.de/sr/




