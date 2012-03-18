Message-ID: <4F6622CC.4080704@ladisch.de>
Date: Sun, 18 Mar 2012 19:00:44 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: [PATCH 0/7] add iso flushing, and drive-by cleanups
References: <4F5E607B.1010109@ladisch.de> <20120317112224.68de1303@stein>
In-Reply-To: <20120317112224.68de1303@stein>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> I wonder though, what about packets at the end of a paused or stopped
> stream?

Well, I was actually concerned about getting a more precise position in
an audio stream ...


 drivers/firewire/core-card.c  |    6 +
 drivers/firewire/core-cdev.c  |   14 ++
 drivers/firewire/core-iso.c   |    6 +
 drivers/firewire/core.h       |    2
 drivers/firewire/ohci.c       |  169 +++++++++++++++++++++++-----------
 include/linux/firewire-cdev.h |   44 +++++++-
 include/linux/firewire.h      |    1
 7 files changed, 180 insertions(+), 62 deletions(-)



