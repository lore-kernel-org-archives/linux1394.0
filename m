From: Dan Maas <dmaas@maasdigital.com>
Subject: Isochronous update
Message-ID: <20021223221239.A14201@morpheus>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 23 19:13:08 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

Hi all - I have just committed a significant update to the new
isochronous API. The OHCI driver is now using buffer-fill mode, which
will enable multi-channel reception and contiguous batch reception
(the last video1394 feature which rawiso has been missing). As a
bonus, this update generalizes the handling of isochronous packets,
and paves the way for better zero-copy operations (sending and
receiving on user-supplied buffers rather than a mmap-ed kernel
buffer).

I have changed the interface between raw1394 and libraw, so if you are
using the new isochronous API, you will need to update both the
ieee1394 kernel sources and libraw1394 for it to work. (I expect
compatibility will be broken perhaps one or two more times before the
API is completely finalized). Applications that do not use the new
isochronous API are unaffected.

I have added all the code for multi-channel reception to the OHCI
driver. However, I cannot enable it since the legacy isochronous API
claims the single multi-channel context for its own exclusive use...

I believe the time has come to get rid of the legacy kernel
isochronous API (hpsb_make_isopacket and highlevel_iso_receive). To
preserve compatibility with user-space programs, I intend to add code
in libraw1394 that emulates the old API on top of the new one. So, the
old API will disappear from the kernel, but user-space programs that
use it (via libraw1394) will continue to work. Any objections?

Regards,
Dan



