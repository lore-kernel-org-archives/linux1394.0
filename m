Date: Wed, 07 Mar 2007 12:11:40 -0500
Message-Id: <m3zm6pnflf.fsf@redhat.com>
From: "Kristian =?utf-8?Q?H=C3=B8gsberg?=" <krh@redhat.com>
Subject: [PATCH 0/21] Another juju patch series
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, stefanr@s5r6.in-berlin.de

Hi,

I'm sending out a series of 21 patches here, but as I'm getting into
the tail end of the development, this is mostly small stuff and bug
fixes.  The few new features in the patch series is generally extra
ioctls to complete the user space interface and allow the raw1394
emulation layer to run.

There's a critical clean-up of the asynchronous transmit DMA code
in there (14/21).  The old DMA code stopped and re-started DMA for
each packet and this doesn't work well and is prone to timing
problems.  The patch moves this part of the driver over to use the
general descriptor handling framework, and fixes flakyness/stalls
under high throughput, while being a nice cleanup.

Diffstat for all the patches says

[krh@localhost linux-2.6]$ diffstat juju-march-6/*
 b/drivers/firewire/fw-card.c        |    7 
 b/drivers/firewire/fw-device-cdev.c |   56 +++++
 b/drivers/firewire/fw-device-cdev.h |   17 +
 b/drivers/firewire/fw-device.c      |   18 +
 b/drivers/firewire/fw-device.h      |    4 
 b/drivers/firewire/fw-ohci.c        |    4 
 b/drivers/firewire/fw-sbp2.c        |    9 
 b/drivers/firewire/fw-topology.c    |   28 +-
 b/drivers/firewire/fw-topology.h    |    3 
 b/drivers/firewire/fw-transaction.c |   34 ++-
 b/drivers/firewire/fw-transaction.h |    2 
 drivers/firewire/fw-card.c          |   42 +--
 drivers/firewire/fw-device-cdev.c   |  196 ++++++++++++-----
 drivers/firewire/fw-device-cdev.h   |   62 ++++-
 drivers/firewire/fw-device.c        |   81 +++++--
 drivers/firewire/fw-device.h        |   13 -
 drivers/firewire/fw-ohci.c          |  397 ++++++++++++++++--------------------
 drivers/firewire/fw-sbp2.c          |   59 +----
 drivers/firewire/fw-transaction.c   |  121 ++++++++++
 drivers/firewire/fw-transaction.h   |   17 -
 20 files changed, 746 insertions(+), 424 deletions(-)

cheers,
Kristian



