From: Jarod Wilson <jwilson@redhat.com>
Subject: [PATCH 0/2] firewire: fw-sbp2: set sane transaction retry limits for
	all sbp2 targets
Date: Thu, 6 Mar 2008 00:15:40 -0500
MIME-Version: 1.0
Message-Id: <200803060015.40357.jwilson@redhat.com>
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

At the moment, the firewire stack doesn't try to set either a retry_limit or 
cycle_limit in the BUSY_TIMEOUT register for the single-phase or dual-phase 
retry protocols, respectively. This is fine with many newer devices that have 
started to implement SBP-3 compliance, because the SBP-3 spec breaks 
compliance with the 1394-1995 spec, which SBP-2-only devices (should) be 
adhering to, which says to set their single-phase protocol retry limit to 
zero and dual-phase cycle_limit to either 0 (not supported) or 200. So if we 
don't set a value for the mandatory single-phase retry_limit, some device 
wind up doing 0 retries, which is a bad thing, because when a controller 
issues an ack_busy_X reply to an incoming read or write from such an SBP-2 
device, it will never reply, resulting in stalled out I/O, which usually 
leads to the SCSI layer offlining the device.

To fix up the situation, the simple fix is to write sane values into the 
BUSY_TIMEOUT register for both retry_limit and cycle_limit. For devices that 
don't support dual-phase, the cycle_limit write is ignored. For devices that 
implement SBP-3 compatibility, the entire register is read-only, but 
populated with sane values to begin with, per the SBP-3 spec, so this write 
is safe in all cases, and results in much more consistent behavior across all 
SBP-2'ish devices.

Heavily tested with a hard disk behind a Prolific PL-3507 bridge chip, which 
is SBP-2 only, and thus was constantly getting offlined due to I/O stalling 
out when requested to retry transmission with a retry_limit of 0. Haven't had 
a single problem with the drive since making these changes.

 drivers/firewire/fw-sbp2.c |   50 ++++++++++++++++++++++++++++++++++++++++---
 1 files changed, 46 insertions(+), 4 deletions(-)

-- 
Jarod Wilson
jwilson@redhat.com



