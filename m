From: Peter Hurley <peter@hurleysoftware.com>
Subject: [PATCH v2 0/3] fix OHCI reset/LPS enable timing
Date: Tue, 25 Feb 2014 09:57:41 -0500
Message-Id: <1393340264-5537-1-git-send-email-peter@hurleysoftware.com>
In-Reply-To: <1393277903-4161-1-git-send-email-peter@hurleysoftware.com>
References: <1393277903-4161-1-git-send-email-peter@hurleysoftware.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net, Peter Hurley <peter@hurleysoftware.com>

Stefan,

This v2 series which fixes the LSI FW323 register access failures
separates the software_reset() into two versions:
the original unmodified, software_reset(), which remains suitable for
ohci_remove/ohci_suspend, and a new software_reset_enable() which now
performs the entire sequence of
 software reset => wait for reset => LPS enable => wait for LPS
which is suitable for ohci_probe/ohci_resume.

software_reset_enable() disables interrupts for a maximum of 100 us;
there is a possibility this will cause regressions with controllers
that fail to respond within this time limit.

However, the reorganization of software_reset_enable() will now easily
accommodate a second wait for reset with interrupts enabled.
I left that behavior out in the hopes that it will not be necessary.

Jay,

Can you test this on your FW323 (I already did on mine) and verify
this fixes the issue?

Regards,

Peter Hurley (3):
  firewire: ohci: Refactor software reset
  firewire: ohci: Refactor LPS enable
  firewire: ohci: Fix reset/LPS timing for Agere/LSI cards

 drivers/firewire/ohci.c | 142 +++++++++++++++++++++++++++++++++---------------
 1 file changed, 98 insertions(+), 44 deletions(-)

-- 
1.8.1.2




