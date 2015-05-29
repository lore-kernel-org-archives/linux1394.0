From: "Whiting, Mark" <mark.whiting@guidancesoftware.com>
Subject: [PATCH 0/3] firewire: fix issues when PAGE_SIZE > 32K
Date: Fri, 29 May 2015 15:10:09 +0000
Message-ID: <FBBFE249EB65AE4DA87AB1530882E21869D4B593@pasmbx02c.guidancesoftware.com>
Content-Language: en-US
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

These patches affect the sbp2 and ohci modules. When the page size is larger
than 32K it no longer fits in the 16-bit length fields throughout various
firewire data structures. This patches the ohci asynchronous receive DMA
contexts and the sbp2 scatterlist mapping.

With these patches I am able to successfully communicate with firewire hard
drives. I haven't done any testing on other architectures (I'm running on a
64-bit MIPS Cavium Octeon III 7120). I also have not touched the isochronous
contexts as I have no devices to test with. These patches may not fix all i=
ssues
with >32K pages but hopefully it can be a starting point for anyone else ha=
ving
problems.

Mark Whiting (2):
  firewire: Fixed async contexts in the OHCI driver when PAGE_SIZE>32K
  firewire: Fixed SBP2 driver when PAGE_SIZE > 32K.

 drivers/firewire/ohci.c | 59 ++++++++++++++++++++++++++++++---------------=
----
 drivers/firewire/sbp2.c | 21 +++++++++++++-----
 2 files changed, 52 insertions(+), 28 deletions(-)

--=20
1.9.0
Mark Whiting | Design Engineer - Hardware | Guidance Software, Inc.=20
1055 E. Colorado Blvd. | Pasadena, CA 91106-2375
Office: 262-832-6868 | Fax: 626-389-6988
www.guidancesoftware.com=A0 |=A0 NASDAQ: GUID




