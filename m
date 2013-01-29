From: Peter Hurley <peter@hurleysoftware.com>
Subject: [PATCH v3 0/6] staging/fwserial: Address reviewer comments
Date: Mon, 28 Jan 2013 20:57:43 -0500
Message-Id: <1359424669-5723-1-git-send-email-peter@hurleysoftware.com>
In-Reply-To: <20130107232206.GA15244@kroah.com>
References: <20130107232206.GA15244@kroah.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux-kernel@vger.kernel.org

Hi Greg,

Here's the delta patches to get from v1 --> v2 of the patch series.
Patches 2,3 & 4 are the "sub-patches" from
  [PATCH v2 3/6] staging/fwserial: Limit tx/rx to 1394-2008 spec maximum

Peter Hurley (6):
  staging/fwserial: Remove bandwidth limit logic
  staging/fwserial: Refer to fw_device as "node"
  staging/fwserial: Simplify max payload calculation
  staging/fwserial: Fold constant MAX_ASYNC_PAYLOAD
  staging/fwserial: Assume firmware is OHCI-complaint
  staging/fwserial: Drop suggestion for helper fn integration

 drivers/staging/fwserial/TODO       |  2 --
 drivers/staging/fwserial/fwserial.c | 15 ++++++++-------
 drivers/staging/fwserial/fwserial.h | 17 +++++++----------
 3 files changed, 15 insertions(+), 19 deletions(-)

-- 
1.8.1.1




