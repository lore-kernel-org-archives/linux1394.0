Date: Sat, 5 Jun 2010 17:07:19 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH libraw1394 0/7] misc libraw1394 fixlets
Message-ID: <tkrat.d11bf14137977e95@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Dan Dennedy <dan@dennedy.org>

Coming as replies: a few proposed libraw1394 patches with minor fixes.

Stefan Richter (7):
      Fix double free in raw1394_destroy_handle.
      Add missing malloc failure checks.
      Fix raw1394_iso_stop on the new firewire backend.
      Treat the kernel's iso context handle as opaque item.
      Always imply iso shutdown in fw_destroy_handle
      tools/testlibraw: Fix a harmless format string bug.
      tools/dumpiso: Add write() return code checks, fix harmless format string bug.

 src/dispatch.c     |   13 ++++---------
 src/fw-iso.c       |   27 +++++++++++++++++----------
 src/fw.c           |   23 +++++++++++++++++------
 src/fw.h           |    1 +
 src/iso.c          |   10 +++++-----
 tools/dumpiso.c    |   22 ++++++++++++----------
 tools/testlibraw.c |    4 ++--
 7 files changed, 58 insertions(+), 42 deletions(-)
-- 
Stefan Richter
-=====-==-=- -==- --=-=
http://arcgraph.de/sr/




