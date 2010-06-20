Date: Sun, 20 Jun 2010 23:03:56 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH libraw1394 0/4] firewire-cdev ABI related updates
In-Reply-To: <tkrat.ba0692c55cd50593@s5r6.in-berlin.de>
Message-ID: <tkrat.36a6d832c9b47414@s5r6.in-berlin.de>
References: <tkrat.ba0692c55cd50593@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Following as replies:  Fix client version mess.  Make use of request
event ABI update that is proposed for kernel 2.6.36; this update is
meant to allow to use more than a single audio device with libffado +
libraw1394 + juju.

I haven't actually tested this with 2 or more audio devices myself yet
(lacking a second FFADO-supported test device), but I did test it with
other devices attached to the same bus which caused FFADO to fail too.
This was because FFADO checks sender node IDs of incoming write requests
to the FCP_RESPONSE register, and these need to match the destination
node ID of a prior outbound write request to the audio device's
FCP_REQUEST register.  In a non-trivial bus configuration, libffado is
affected from libraw1394 passing up bogus sender node IDs.  However, the
fundamental fault is with the kernel's ABI which hides such miniscule
details like the identity of a requester.

After this update, I can for example run an audio device and a camcorder
on the same bus, with jackd + libffado accessing the former and Kino the
latter, in parallel and with any order of PHY IDs among the nodes.

Stefan Richter (4):
      Do not use a random FW_CDEV_VERSION as our implemented ABI version
      Rename a few kernel ABI testing helpers.
      Fix FCP and ARM source node ID on new firewire backend.
      Filter incoming requests per card.

 src/fw-iso.c |   15 ++++--
 src/fw.c     |  144 ++++++++++++++++++++++++++++++++++++++--------------------
 src/fw.h     |    1 +
 3 files changed, 106 insertions(+), 54 deletions(-)
-- 
Stefan Richter
-=====-==-=- -==- =-=--
http://arcgraph.de/sr/




