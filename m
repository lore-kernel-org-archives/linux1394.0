From: Chris Boot <bootc@bootc.net>
Subject: [PATCH 0/2] sbp-target: a couple of overdue patches...
Date: Tue, 11 Dec 2012 21:58:46 +0000
Message-Id: <1355263128-117485-1-git-send-email-bootc@bootc.net>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: target-devel <target-devel@vger.kernel.org>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Hi all,

Here are a couple of patches to the sbp-target. One is a minor cleanup
suggested by Stefan Richter almost as soon as the target made it into the kernel
that I've been sitting on for no reason, and the other some error path cleanup
in sbp_make_tpg() as reported by Chen Gang.

Sadly my sbp-target test rig is out of commission at the moment so the 2nd patch
has not been tested more than just for compilation. Recommendations for PCI-e
FW800 cards gladly accepted, even better if they have working MSI-X so they can
be easily passed through to a KVM VM.

Cheers,
Chris

Chris Boot (2):
  sbp-target: use simple assignment in tgt_agent_rw_agent_state()
  sbp-target: fix error path in sbp_make_tpg()

 drivers/target/sbp/sbp_target.c |   24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

-- 
1.7.10.4




