Date: Sat, 30 May 2009 14:59:30 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH libraw1394 0/3] some more enhancements and fixes to juju
	backend
Message-ID: <tkrat.4c8936b0194894f8@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

Coming in replies:

Stefan Richter (3):
      Use new async stream ioctl
      Fix memory leaks with async requests on firewire-core
      Remove an unused struct member

 src/dispatch.c |    2 +-
 src/fw.c       |   77 +++++++++++++++++++++++++++++++++++++----------
 src/fw.h       |    3 +-
 3 files changed, 62 insertions(+), 20 deletions(-)

These apply after the following patches from January.  Dan, do you want
me to repost those too?

Stefan Richter (3):
      Use new broadcast request ioctl
      Use new iso resource allocation ioctls
      Iso reception: Use packet timestamps in juju ABI v2

The status of libraw1394 support on firewire-core after all six patches
will be:

The following functions still remain unimplemented in libraw1394's juju
(firewire-core) backend:

  - Sending raw asynchronous packets with raw1394_async_send() and
    raw1394_start_async_send().  These could apparently be implemented
    by unwrapping them into the higher-level request types.  Care needs
    to be taken with callbacks and object lifetimes.

  - Sending PHY packets with raw1394_phy_packet_write() and
    raw1394_start_phy_packet_write().  Not supported by the new kernel
    driver API.

  - Modifying the local configuration ROM with
    raw1394_update_config_rom().  Not supported by the new kernel driver
    API.

  - Multichannel reception.  Not implemented in the new kernel drivers.

Furthermore, FCP listening is limited to a single listener at a time.
This is a flaw in the firewire-core driver which will eventually be
fixed there; AFAIU no modification to libraw1394 will be necessary for
this to be fixed.
-- 
Stefan Richter
-=====-==--= -=-= ====-
http://arcgraph.de/sr/




