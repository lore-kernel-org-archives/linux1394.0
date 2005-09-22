Message-Id: <20050922232530.911725000@conifer.conscoop.ottawa.on.ca>
References: <20050922232437.426645000@conifer.conscoop.ottawa.on.ca>
From: scjody@modernduck.com
Subject: [patch 07/10] late spinlock initialization in ieee1394/ohci
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Sep 22 16:28:24 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Content-Disposition: inline; filename=late_spinlock_initialization.patch
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

tree 986c5aa31761cbc186b4de7b410d539633f5ceb1
parent a46206e74e1897bf34d6b58f0991a0d6f3797e27
author Al Viro <viro@parcelfarce.linux.theplanet.co.uk> Thu, 25 Aug 2005 23:13:14 +0100
committer Linus Torvalds <torvalds@g5.osdl.org> Sat, 27 Aug 2005 06:30:30 -0700

[PATCH] late spinlock initialization in ieee1394/ohci

spinlock used in irq handler should be initialized before registering
irq, even if we know that our device has interrupts disabled; handler
is registered shared and taking spinlock is done unconditionally.  As
it is, we can and do get oopsen on boot for some configuration, depending
on irq routing - I've got a reproducer.

Signed-off-by: Al Viro <viro@parcelfarce.linux.theplanet.co.uk>
Signed-off-by: Ben Collins <bcollins@debian.org>
Signed-off-by: Linus Torvalds <torvalds@osdl.org>
Signed-off-by: Jody McIntyre <scjody@steamballoon.com>

 drivers/ieee1394/ohci1394.c |    8 +++++++-
 1 files changed, 7 insertions(+), 1 deletion(-)

Index: ieee1394/ohci1394.c
===================================================================
--- ieee1394.orig/ohci1394.c
+++ ieee1394/ohci1394.c
@@ -478,7 +478,6 @@ static void ohci_initialize(struct ti_oh
 	int num_ports, i;
 
 	spin_lock_init(&ohci->phy_reg_lock);
-	spin_lock_init(&ohci->event_lock);
 
 	/* Put some defaults to these undefined bus options */
 	buf = reg_read(ohci, OHCI1394_BusOptions);
@@ -3402,7 +3401,14 @@ static int __devinit ohci1394_pci_probe(
 	/* We hopefully don't have to pre-allocate IT DMA like we did
 	 * for IR DMA above. Allocate it on-demand and mark inactive. */
 	ohci->it_legacy_context.ohci = NULL;
+	spin_lock_init(&ohci->event_lock);
 
+	/*
+	 * interrupts are disabled, all right, but... due to SA_SHIRQ we
+	 * might get called anyway.  We'll see no event, of course, but
+	 * we need to get to that "no event", so enough should be initialized
+	 * by that point.
+	 */
 	if (request_irq(dev->irq, ohci_irq_handler, SA_SHIRQ,
 			 OHCI1394_DRIVER_NAME, ohci))
 		FAIL(-ENOMEM, "Failed to allocate shared interrupt %d", dev->irq);

--



