Message-ID: <4F85A4CB.5050204@ladisch.de>
Date: Wed, 11 Apr 2012 17:35:39 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: [PATCH 0/6] error handling improvements
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sf.net

... I just got annoyed that the "BM lock failed" and "giving up" messages
did not show the actual error; and fixed other things along the way.

 drivers/firewire/core-card.c        |    4
 drivers/firewire/core-device.c      |  124 +++++++++++++---------------
 drivers/firewire/core-transaction.c |   26 +++++
 include/linux/firewire.h            |    1
 sound/firewire/lib.c                |   28 ------
 sound/firewire/lib.h                |    1
 6 files changed, 91 insertions(+), 93 deletions(-)

