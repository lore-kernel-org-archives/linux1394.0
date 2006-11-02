Date: Thu, 2 Nov 2006 21:16:08 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 00/15] reduce code size of sbp2
Message-ID: <tkrat.9c1e9f9fae4354ff@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

The following series of patches reduces sbp2.[ch] by 20%.

 drivers/ieee1394/sbp2.c | 2150 +++++++++++++++-------------------------
 drivers/ieee1394/sbp2.h |  309 ++---
 2 files changed, 934 insertions(+), 1525 deletions(-)

01/15 ieee1394: sbp2: remove irritating log message
02/15 ieee1394: sbp2: clean up function declarations
03/15 ieee1394: sbp2: remove dead code
04/15 ieee1394: sbp2: remove duplicate code
05/15 ieee1394: sbp2: consolidate log levels
06/15 ieee1394: sbp2: remove debug macros
07/15 ieee1394: sbp2: coding style of some macros
08/15 ieee1394: sbp2: remove superfluous comments
09/15 ieee1394: sbp2: some conditions in queue_command are unlikely
10/15 ieee1394: sbp2: clean up sbp2_ namespace
11/15 ieee1394: sbp2: proper unit in module parameter description
12/15 ieee1394: sbp2: remove unused struct members
13/15 ieee1394: sbp2: more concise names for types and variables
14/15 ieee1394: sbp2: use list_move_tail()
15/15 ieee1394: sbp2: update comment on things to do

Most of these are supposed to not change behavior of the driver at all. 
Some change strings in log messages or a parameter description.  Patch
04/15 changes (= minimally improves AFAICT) behaviour in a rare border
case.
-- 
Stefan Richter
-=====-=-==- =-== ---=-
http://arcgraph.de/sr/




