From: Dan Maas <dmaas@maasdigital.com>
Subject: legacy ISO reception API removed / multi-channel enabled
Message-ID: <20030105162810.A12603@morpheus>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan  5 13:29:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I have removed the legacy ISO reception API (ISO_LISTEN_CHANNEL etc)
from ohci1394. This finally allows multichannel reception with the new
and improved "rawiso" API!

I have added emulation code to libraw1394 that supports the legacy ISO
API using rawiso; therefore, existing programs that use the legacy API
should continue to work fine. (in fact they will work better than
before thanks to the improvements in rawiso :). If anyone notices
problems with the emulation, please let me know.

I am planning to remove the legacy ISO transmission API also, as soon
as I can successfully emulate it with rawiso. At that point we can
clean out a lot of the ieee1394 midlevel infrastructure that supported
the old API.

NOTE: this means that pcilynx will no longer allow isochronous
reception or transmission until someone implements rawiso for the
pcilynx driver... I don't think this is a big problem because most
isochronous applications use OHCI-specific drivers anyway (video1394
and dv1394), and users have been telling me that rawiso multi-channel
reception is a very high priority.

(if anyone wants to write the pcilynx rawiso implementation, please
get in touch with me)

Regards,
Dan



