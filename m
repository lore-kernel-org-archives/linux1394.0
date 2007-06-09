Date: Sat, 9 Jun 2007 19:31:14 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] firewire: fix hang after card ejection
In-Reply-To: <466A8A6E.2060007@s5r6.in-berlin.de>
Message-ID: <tkrat.8bcfe80329275efe@s5r6.in-berlin.de>
References: <11810860252987-git-send-email-krh@redhat.com>
	<466A8A6E.2060007@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>

I wrote:
> ejecting the CardBus card while fw-ohci is loaded results in
> immediate lockup.  (Seen with Juju backported onto 2.6.20.y.  I didn't
> get a panic message.)

Also happens with the VIA card.  Here is the fix.  Works with the card
alone and with an SBP-2 device connected.


From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: firewire: fix hang after card ejection

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/firewire/fw-ohci.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

Index: linux/drivers/firewire/fw-ohci.c
===================================================================
--- linux.orig/drivers/firewire/fw-ohci.c
+++ linux/drivers/firewire/fw-ohci.c
@@ -1003,7 +1003,7 @@ static irqreturn_t irq_handler(int irq, 
 
 	event = reg_read(ohci, OHCI1394_IntEventClear);
 
-	if (!event)
+	if (!event || !~event)
 		return IRQ_NONE;
 
 	reg_write(ohci, OHCI1394_IntEventClear, event);


-- 
Stefan Richter
-=====-=-=== -==- -=--=
http://arcgraph.de/sr/




