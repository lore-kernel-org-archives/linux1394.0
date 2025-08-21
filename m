From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: [PATCH 0/4] firewire: ohci: remove obsolete module-level debug
 parameter
Date: Thu, 21 Aug 2025 09:30:13 +0900
Message-ID: <20250821003017.186752-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

Hi,

The "firewire-ohci" module has long provided a "debug" parameter that
enabled debug logging by calling printk() from hardIRQ context.

Between v6.11 and v6.12, a series of tracepoints events have been added as
a more suitable alternative. Since v6.12, a commit cd7023729877
("firewire: ohci: deprecate debug parameter") has already marked the
parameter as deprecated.

This series removes the parameter, as its functionality is now fully
covered by tracepoints.

Takashi Sakamoto (4):
  firewire: ohci: remove obsolete debug logging for IRQ events
  firewire: ohci: remove obsolete debug logging for selfID sequence
  firewire: ohci: remove obsolete debug logging for AT/AR results
  firewire: ohci: remove obsolete module-level debug parameter

 drivers/firewire/ohci.c | 248 ++++------------------------------------
 1 file changed, 20 insertions(+), 228 deletions(-)


base-commit: c17b750b3ad9f45f2b6f7e6f7f4679844244f0b9
-- 
2.48.1




