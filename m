Message-ID: <45F1E41B.1060301@s5r6.in-berlin.de>
Date: Fri, 09 Mar 2007 23:47:55 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: fixed-history juju branch at git.kernel.org
References: <tkrat.fe9aa77da3ab3b81@s5r6.in-berlin.de>	<45ED7E81.5060002@redhat.com>
	<45EF30E8.1090903@s5r6.in-berlin.de>
	<59ad55d30703071350o7fa1dd11j115d3d0a989c9679@mail.gmail.com>
	<45EF3A2A.6070609@s5r6.in-berlin.de>
In-Reply-To: <45EF3A2A.6070609@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

I finally built a v2.6.21-rc3 based "juju" branch in linux1394-2.6.git.
 From now on I aim to keep this branch a linearly appended history from
which people can reliably pull from.  (In contrast, I rebuild the
"master" branch sometimes.)  I also took the liberty to prepend
"firewire: " to all Juju-related commit headings.  It is redundant but
customary to use such subsystem prefixes.

Whether this branch will be directly used if it comes to a submission to
Linus at some point remains to be seen.  But it should be possible to
use it for that.

$ git diff --stat=72 --summary v2.6.21-rc3..juju
 drivers/Makefile                  |    1 +
 drivers/firewire/Kconfig          |   60 +
 drivers/firewire/Makefile         |   10 +
 drivers/firewire/fw-card.c        |  536 ++++++++
 drivers/firewire/fw-device-cdev.c |  836 ++++++++++++
 drivers/firewire/fw-device-cdev.h |  221 ++++
 drivers/firewire/fw-device.c      |  657 ++++++++++
 drivers/firewire/fw-device.h      |  141 +++
 drivers/firewire/fw-iso.c         |  167 +++
 drivers/firewire/fw-ohci.c        | 1954 +++++++++++++++++++++++++++++
 drivers/firewire/fw-ohci.h        |  153 +++
 drivers/firewire/fw-sbp2.c        | 1145 +++++++++++++++++
 drivers/firewire/fw-topology.c    |  518 ++++++++
 drivers/firewire/fw-topology.h    |   94 ++
 drivers/firewire/fw-transaction.c |  889 +++++++++++++
 drivers/firewire/fw-transaction.h |  500 ++++++++
 drivers/ieee1394/Kconfig          |    2 +
 17 files changed, 7884 insertions(+), 0 deletions(-)
 create mode 100644 drivers/firewire/Kconfig
 create mode 100644 drivers/firewire/Makefile
 create mode 100644 drivers/firewire/fw-card.c
 create mode 100644 drivers/firewire/fw-device-cdev.c
 create mode 100644 drivers/firewire/fw-device-cdev.h
 create mode 100644 drivers/firewire/fw-device.c
 create mode 100644 drivers/firewire/fw-device.h
 create mode 100644 drivers/firewire/fw-iso.c
 create mode 100644 drivers/firewire/fw-ohci.c
 create mode 100644 drivers/firewire/fw-ohci.h
 create mode 100644 drivers/firewire/fw-sbp2.c
 create mode 100644 drivers/firewire/fw-topology.c
 create mode 100644 drivers/firewire/fw-topology.h
 create mode 100644 drivers/firewire/fw-transaction.c
 create mode 100644 drivers/firewire/fw-transaction.h
-- 
Stefan Richter
-=====-=-=== --== -=--=
http://arcgraph.de/sr/



