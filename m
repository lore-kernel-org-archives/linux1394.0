Date: Tue, 8 Mar 2011 20:44:41 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: libraw1394 v2.0.7 released
Message-ID: <20110308204441.2dc4b44c@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux1394-user@lists.sourceforge.net

Hi all,

here is another small bugfix release for libraw1394, Linux' legacy
programming interface to low-level IEEE 1394 I/O.  It fixes playback
to some audio devices based on the DICE chipset.

Gitweb:
      https://git.kernel.org/?p=libs/ieee1394/libraw1394.git

Git clone:
      git://git.kernel.org/pub/scm/libs/ieee1394/libraw1394.git
      https://git.kernel.org/pub/scm/libs/ieee1394/libraw1394.git

Tarball:
      https://www.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.0.7.tar.gz
      https://www.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.0.7.tar.gz.sign
      https://www.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.0.7.tar.bz2
      https://www.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.0.7.tar.bz2.sign
      ftp://ftp.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.0.7.tar.gz
      ftp://ftp.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.0.7.tar.gz.sign
      ftp://ftp.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.0.7.tar.bz2
      ftp://ftp.kernel.org/pub/linux/libs/ieee1394/libraw1394-2.0.7.tar.bz2.sign

Shortlog and diffstat since v2.0.6:

Clemens Ladisch (2):
      do not delay iso packet queueing
      fix start_on_cycle on firewire-core

Stefan Richter (1):
      configure.ac, Changelog, NEWS: update to version 2.0.7

 ChangeLog    |   12 ++++++++++++
 NEWS         |    3 +++
 configure.ac |    2 +-
 src/fw-iso.c |   41 ++++++++++++++++++++++++++++++++++-------
 4 files changed, 50 insertions(+), 8 deletions(-)
-- 
Stefan Richter
-=====-==-== --== -=---
http://arcgraph.de/sr/



