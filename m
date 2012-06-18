Date: Mon, 18 Jun 2012 02:27:13 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 0/4 libraw1394] Two API additions: Config ROM manipulation,
	read-cycle-timer improvement
Message-ID: <20120618022713.78d98e88@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jonathan Woithe <jwoithe@just42.net>

As announced earlier, I added some bits to bad old libraw1394 for those
last hold-outs who still use it. :-)

Coming up in replies for review, and also available at the "testing"
branch of

    git://git.kernel.org/pub/scm/libs/ieee1394/libraw1394.git testing

are the following changes:

B.J. Buchalter (1):
      Add raw1394_add_config_rom_descriptor() and raw1394_remove_config_rom_descriptor() API

Stefan Richter (3):
      Tweak raw1394_add_config_rom_descriptor() API, add documentation and test case
      Add raw1394_read_cycle_timer_and_clock() API
      Increase libtool version to 2.1.0

 configure.ac       |    8 +++----
 src/dispatch.c     |   47 ++++++++++++++++++++++++++++++++++++
 src/fw-iso.c       |   19 +++++++++++++--
 src/fw.c           |   34 ++++++++++++++++++++++++++
 src/fw.h           |   10 ++++++--
 src/raw1394.h      |   92 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++---
 tools/testlibraw.c |   70 +++++++++++++++++++++++++++++++++++++++++++++++++++---
 7 files changed, 266 insertions(+), 14 deletions(-)
-- 
Stefan Richter
-=====-===-- -==- =--=-
http://arcgraph.de/sr/



