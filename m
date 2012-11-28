From: Peter Hurley <peter@hurleysoftware.com>
Subject: [PATCH 0/3] staging/fwserial: Address reviewer comments
Date: Wed, 28 Nov 2012 14:51:21 -0500
Message-Id: <1354132284-3268-1-git-send-email-peter@hurleysoftware.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux1394-devel@lists.sourceforge.net

Hi Stefan,

When you have an opportunity, would you review and ack these changes
that reflect our email chain to-date? Let me know if there's anything
I left out or misrepresented/misunderstood.

Thanks,
Peter

Peter Hurley (3):
  staging/fwserial: Refine Kconfig help text
  staging/fwserial: Limit tx/rx to 1394-2008 spec maximum
  staging/fwserial: Update TODO file per reviewer comments

 drivers/staging/fwserial/Kconfig    |  4 +++-
 drivers/staging/fwserial/TODO       | 14 +++-----------
 drivers/staging/fwserial/fwserial.c |  2 +-
 drivers/staging/fwserial/fwserial.h |  6 +++---
 4 files changed, 10 insertions(+), 16 deletions(-)

-- 
1.8.0




