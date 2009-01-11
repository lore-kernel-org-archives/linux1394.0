Date: Sun, 11 Jan 2009 22:43:34 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH libraw1394 0/3] Update to 2.6.30 kernel features
Message-ID: <tkrat.0ce263ceb0321f31@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

Coming in follow-ups:

Stefan Richter (3):
      Use new broadcast request ioctl
      Use new iso resource allocation ioctls
      Iso reception: Use packet timestamps in juju ABI v2

 src/dispatch.c |   10 +++-
 src/fw-iso.c   |   16 ++++++-
 src/fw.c       |  112 +++++++++++++++++++++++++++++++++++++++++++++++-
 src/fw.h       |    7 +++
 4 files changed, 138 insertions(+), 7 deletions(-)
-- 
Stefan Richter
-=====-==--= ---= -=-==
http://arcgraph.de/sr/




