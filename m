Date: Thu, 26 Jul 2007 01:37:04 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [RFC PATCH 0/6] fw-sbp2: multi LU support and related changes
Message-ID: <tkrat.5b5d4afd766f775e@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>

The following set of patches adds support for SBP-2 bridges with
multiple logical units, such as multi HDD devices (except hardware
RAID0/1 setups which expose only one logical unit, hence were already
supported) or CD-ROM changers (with a logical unit for the reader and
another for the changer robotics).

1/6 firewire: fw-sbp2: sanitize list handling
2/6 firewire: remove unused macros
3/6 firewire: fw-sbp2: use one Scsi_Host for all targets
4/6 firewire: fw-sbp2: split logical unit data from target data
5/6 firewire: fw-sbp2: add support for multiple logical units per target
6/6 firewire: fw-sbp2: remove some log messages

 drivers/firewire/fw-device.h |    5
 drivers/firewire/fw-sbp2.c   |  583 +++++++++++++++++++++--------------
 2 files changed, 351 insertions(+), 237 deletions(-)

Patches 1/6, 2/6, and 6/6 are functionally rather unrelated, but the
order of application of the patches is important, that's why I am
including them in this series.

I'm not sure if the data model in 4/6 and 5/6 is ideal; perhaps I try
another approach and see how it works out.  See comments in 5/6.

I successfully tested it with a dual LU bridge from IOI whose ROM layout
is a little bit unexpected:  It shows itself as a dual target bridge
with 1 LU per target.  This could have worked even without this patchset
if it weren't for the previously hardwiring of the LUN to 0000. Although
I am confident that this patch set works with most kinds of multi LU
devices, more testing with a variety of devices is certainly desirable.

A potential weakness of Juju is that extended ROM parts according to
IEEE 1212 clause 7.7.18 and instance directuries according to clause
7.7.15 are not supported.  My guess is though that no SBP-2 devices
actually use them.
-- 
Stefan Richter
-=====-=-=== -=== ==-=-
http://arcgraph.de/sr/




