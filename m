Date: Mon, 2 Apr 2012 00:57:47 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] firewire: ohci: handle register access failure in SClk domain
Message-ID: <20120402005747.5de68180@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Vianney <vidac2000@yahoo.fr>, Joel Bourrigaud <joel@bourrigaud.info>, Ming Lei <ming.lei@canonical.com>, Marc Legris <marc.legris@canonical.com>, Nikita Kitaev <nikitakit@gmail.com>, Klaus Pedersen <projectu@gmail.com>, Steve Kroon <kroon@sun.ac.za>, Nils Cant <nils@krash.be>, Robrecht Dewaele <robrecht.dewaele@gmail.com>, =?UTF-8?B?QmrDuHJuIEZvcmJvcmQ=?= <bforbord@broadpark.no>

One of the changes from OHCI-1394 v1.0 to v1.1 is that the PHY's SClk
signal may sometimes not be present during normal operation, and
accesses to certain registers fail then.  See OHCI-1394 v1.1 sections
1.4.1, 4., and 6.1.

The specification does not tell us though how to recover from this
condition.

This patch adds a check for this condition at each and every register
access within the SClk domain.  If the access failure is encountered,
the access is retried 20 times in a busy loop in atomic contexts, or
with 50 ms period (i.e. 1 second total retry time) in process contexts.
If the failure persists, the error is passed up to higher layers.  For
example, if loss of SClk persists when the controller is initialized or
is woken up in PM resume, the controller is not enabled and the
pci_probe or resume fails.

Since some of the accesses are in performance sensitive paths, notably
cycleTimer access in the interrupt handler, this patch should perhaps
be followed up by an optimization for OHCI 1.0 controllers and maybe
some known good OHCI 1.1 controllers which don't need the regAccessFail
check, to skip the expensive MMIOs on them.

regAccessFail has been seen with the following devices:

Texas Instruments PCIxx21 FireWire + CardBus + flash memory card
controller in a Toshiba Satellite:
https://bugzilla.redhat.com/show_bug.cgi?id=3D608544

O2 Micro FireWire + flash memory card controller in various Dell
laptops:
https://bugs.launchpad.net/ubuntu/+source/linux/+bug/801719
https://bugs.launchpad.net/ubuntu/+source/linux/+bug/881688
http://marc.info/?l=3Dlinux1394-devel&m=3D132309283531423
http://marc.info/?l=3Dlinux1394-devel&m=3D132368567907469
and several more reports.

Pinnacle MovieBoard:
http://git.kernel.org/?p=3Dlinux/kernel/git/torvalds/linux.git;a=3Dcommit;h=
=3D7f7e37115a8b
http://marc.info/?l=3Dlinux1394-devel&m=3D130714243325962

I don't have access to TI PCIxx21 and O2 Micro, hence tested this only
on several good controllers which never raise regAccessFail and on the
MovieBoard.  In case of the latter, the driver now detects the condition
as intended but still end up in a lock-up due to an interrupt storm or
even in a panic when SClk loss happens; so we need to keep the MovieBoard
disabled for now.

Tests on an affected Toshiba or Dell laptop would be much appreciated.
My hope is that their PM resume problem is fixed by the access retries
with pauses until SClk is on in ohci_enable.

Cc: Ming Lei <ming.lei@canonical.com>
Reported-by: Bj=C3=B8rn Forbord <bforbord@broadpark.no>
Reported-by: Joel Bourrigaud <joel@bourrigaud.info>
Reported-by: Klaus Pedersen <projectu@gmail.com>
Reported-by: Marc Legris <marc.legris@canonical.com>
Reported-by: Michael Heutzwer
Reported-by: Nikita Kitaev <nikitakit@gmail.com>
Reported-by: Nils Cant <nils@krash.be>
Reported-by: Robrecht Dewaele <robrecht.dewaele@gmail.com>
Reported-by: Steve Kroon <kroon@sun.ac.za>
Reported-by: Vianney <vidac2000@yahoo.fr>
Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/firewire/core-card.c        |   13 -
 drivers/firewire/core-cdev.c        |    4=20
 drivers/firewire/core-iso.c         |    4=20
 drivers/firewire/core-transaction.c |   26 +-
 drivers/firewire/core.h             |    6=20
 drivers/firewire/net.c              |    4=20
 drivers/firewire/ohci.c             |  459 ++++++++++++++++++++--------
 drivers/firewire/ohci.h             |   47 ++-
 include/linux/firewire.h            |    2=20
 9 files changed, 385 insertions(+), 180 deletions(-)

--- a/drivers/firewire/core-card.c
+++ b/drivers/firewire/core-card.c
@@ -607,10 +607,7 @@ static void dummy_send_request(struct fw
 	packet->callback(packet, card, RCODE_CANCELLED);
 }
=20
-static void dummy_send_response(struct fw_card *card, struct fw_packet *pa=
cket)
-{
-	packet->callback(packet, card, RCODE_CANCELLED);
-}
+#define dummy_send_response dummy_send_request
=20
 static int dummy_cancel_packet(struct fw_card *card, struct fw_packet *pac=
ket)
 {
@@ -646,15 +643,13 @@ static int dummy_queue_iso(struct fw_iso
 	return -ENODEV;
 }
=20
-static void dummy_flush_queue_iso(struct fw_iso_context *ctx)
-{
-}
-
-static int dummy_flush_iso_completions(struct fw_iso_context *ctx)
+static int dummy_flush_queue_iso(struct fw_iso_context *ctx)
 {
 	return -ENODEV;
 }
=20
+#define dummy_flush_iso_completions dummy_flush_queue_iso
+
 static const struct fw_card_driver dummy_driver_template =3D {
 	.read_phy_reg		=3D dummy_read_phy_reg,
 	.update_phy_reg		=3D dummy_update_phy_reg,
--- a/drivers/firewire/core-cdev.c
+++ b/drivers/firewire/core-cdev.c
@@ -1185,11 +1185,11 @@ static int ioctl_get_cycle_timer2(struct
 	struct fw_card *card =3D client->device->card;
 	struct timespec ts =3D {0, 0};
 	u32 cycle_time;
-	int ret =3D 0;
+	int ret;
=20
 	local_irq_disable();
=20
-	cycle_time =3D card->driver->read_csr(card, CSR_CYCLE_TIME);
+	ret =3D card->driver->read_csr(card, CSR_CYCLE_TIME, &cycle_time);
=20
 	switch (a->clk_id) {
 	case CLOCK_REALTIME:      getnstimeofday(&ts);                   break;
--- a/drivers/firewire/core-iso.c
+++ b/drivers/firewire/core-iso.c
@@ -186,9 +186,9 @@ int fw_iso_context_queue(struct fw_iso_c
 }
 EXPORT_SYMBOL(fw_iso_context_queue);
=20
-void fw_iso_context_queue_flush(struct fw_iso_context *ctx)
+int fw_iso_context_queue_flush(struct fw_iso_context *ctx)
 {
-	ctx->card->driver->flush_queue_iso(ctx);
+	return ctx->card->driver->flush_queue_iso(ctx);
 }
 EXPORT_SYMBOL(fw_iso_context_queue_flush);
=20
--- a/drivers/firewire/core-transaction.c
+++ b/drivers/firewire/core-transaction.c
@@ -1073,20 +1073,28 @@ static void handle_registers(struct fw_c
 	case CSR_CYCLE_TIME:
 	case CSR_BUS_TIME:
 	case CSR_BUSY_TIMEOUT:
-		if (tcode =3D=3D TCODE_READ_QUADLET_REQUEST)
-			*data =3D cpu_to_be32(card->driver->read_csr(card, reg));
-		else if (tcode =3D=3D TCODE_WRITE_QUADLET_REQUEST)
-			card->driver->write_csr(card, reg, be32_to_cpu(*data));
-		else
+		if (tcode =3D=3D TCODE_READ_QUADLET_REQUEST) {
+			if (card->driver->read_csr(card, reg, payload) < 0)
+				rcode =3D RCODE_CONFLICT_ERROR;
+			else
+				cpu_to_be32s(payload);
+		} else if (tcode =3D=3D TCODE_WRITE_QUADLET_REQUEST) {
+			if (card->driver->write_csr(card, reg,
+						    be32_to_cpu(*data)) < 0)
+				rcode =3D RCODE_CONFLICT_ERROR;
+		} else {
 			rcode =3D RCODE_TYPE_ERROR;
+		}
 		break;
=20
 	case CSR_RESET_START:
-		if (tcode =3D=3D TCODE_WRITE_QUADLET_REQUEST)
-			card->driver->write_csr(card, CSR_STATE_CLEAR,
-						CSR_STATE_BIT_ABDICATE);
-		else
+		if (tcode =3D=3D TCODE_WRITE_QUADLET_REQUEST) {
+			if (card->driver->write_csr(card, CSR_STATE_CLEAR,
+						    CSR_STATE_BIT_ABDICATE) < 0)
+				rcode =3D RCODE_CONFLICT_ERROR;
+		} else {
 			rcode =3D RCODE_TYPE_ERROR;
+		}
 		break;
=20
 	case CSR_SPLIT_TIMEOUT_HI:
--- a/drivers/firewire/core.h
+++ b/drivers/firewire/core.h
@@ -86,8 +86,8 @@ struct fw_card_driver {
 	int (*enable_phys_dma)(struct fw_card *card,
 			       int node_id, int generation);
=20
-	u32 (*read_csr)(struct fw_card *card, int csr_offset);
-	void (*write_csr)(struct fw_card *card, int csr_offset, u32 value);
+	int (*read_csr)(struct fw_card *card, int csr_offset, u32 *value);
+	int (*write_csr)(struct fw_card *card, int csr_offset, u32 value);
=20
 	struct fw_iso_context *
 	(*allocate_iso_context)(struct fw_card *card,
@@ -104,7 +104,7 @@ struct fw_card_driver {
 			 struct fw_iso_buffer *buffer,
 			 unsigned long payload);
=20
-	void (*flush_queue_iso)(struct fw_iso_context *ctx);
+	int (*flush_queue_iso)(struct fw_iso_context *ctx);
=20
 	int (*flush_iso_completions)(struct fw_iso_context *ctx);
=20
--- a/drivers/firewire/net.c
+++ b/drivers/firewire/net.c
@@ -880,8 +880,8 @@ static void fwnet_receive_broadcast(stru
 	spin_unlock_irqrestore(&dev->lock, flags);
=20
 	if (retval >=3D 0)
-		fw_iso_context_queue_flush(dev->broadcast_rcv_context);
-	else
+		retval =3D fw_iso_context_queue_flush(dev->broadcast_rcv_context);
+	if (retval < 0)
 		dev_err(&dev->netdev->dev, "requeue failed\n");
 }
=20
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -202,6 +202,7 @@ struct fw_ohci {
 	 */
 	spinlock_t lock;
=20
+	spinlock_t sclk_domain_reg_lock;
 	struct mutex phy_reg_mutex;
=20
 	void *misc_buffer;
@@ -360,7 +361,7 @@ static void log_irqs(struct fw_ohci *ohc
 		return;
=20
 	dev_notice(ohci->card.device,
-	    "IRQ %08x%s%s%s%s%s%s%s%s%s%s%s%s%s%s%s\n", evt,
+	    "IRQ %08x%s%s%s%s%s%s%s%s%s%s%s%s%s%s\n", evt,
 	    evt & OHCI1394_selfIDComplete	? " selfID"		: "",
 	    evt & OHCI1394_RQPkt		? " AR_req"		: "",
 	    evt & OHCI1394_RSPkt		? " AR_resp"		: "",
@@ -372,7 +373,6 @@ static void log_irqs(struct fw_ohci *ohc
 	    evt & OHCI1394_cycleTooLong		? " cycleTooLong"	: "",
 	    evt & OHCI1394_cycle64Seconds	? " cycle64Seconds"	: "",
 	    evt & OHCI1394_cycleInconsistent	? " cycleInconsistent"	: "",
-	    evt & OHCI1394_regAccessFail	? " regAccessFail"	: "",
 	    evt & OHCI1394_unrecoverableError	? " unrecoverableError"	: "",
 	    evt & OHCI1394_busReset		? " busReset"		: "",
 	    evt & ~(OHCI1394_selfIDComplete | OHCI1394_RQPkt |
@@ -380,8 +380,7 @@ static void log_irqs(struct fw_ohci *ohc
 		    OHCI1394_respTxComplete | OHCI1394_isochRx |
 		    OHCI1394_isochTx | OHCI1394_postedWriteErr |
 		    OHCI1394_cycleTooLong | OHCI1394_cycle64Seconds |
-		    OHCI1394_cycleInconsistent |
-		    OHCI1394_regAccessFail | OHCI1394_busReset)
+		    OHCI1394_cycleInconsistent | OHCI1394_busReset)
 						? " ?"			: "");
 }
=20
@@ -520,14 +519,14 @@ static void log_ar_at_event(struct fw_oh
 	}
 }
=20
-static inline void reg_write(const struct fw_ohci *ohci, int offset, u32 d=
ata)
+static inline u32 reg_read(const struct fw_ohci *ohci, int offset)
 {
-	writel(data, ohci->registers + offset);
+	return readl(ohci->registers + offset);
 }
=20
-static inline u32 reg_read(const struct fw_ohci *ohci, int offset)
+static inline void reg_write(const struct fw_ohci *ohci, int offset, u32 d=
ata)
 {
-	return readl(ohci->registers + offset);
+	writel(data, ohci->registers + offset);
 }
=20
 static inline void flush_writes(const struct fw_ohci *ohci)
@@ -536,6 +535,82 @@ static inline void flush_writes(const st
 	reg_read(ohci, OHCI1394_Version);
 }
=20
+/* caller must hold sclk_domain_reg_lock */
+static int check_reg_access_fail(const struct fw_ohci *ohci)
+{
+	u32 reg =3D reg_read(ohci, OHCI1394_IntEventSet);
+
+	if (!~reg)
+		return -ENODEV; /* Card was ejected. */
+
+	if (reg & OHCI1394_regAccessFail) {
+		reg_write(ohci, OHCI1394_IntEventClear, OHCI1394_regAccessFail);
+		/* Clear the bit before any other reg_write in SCLK domain. */
+		mmiowb();
+		return -EAGAIN;
+	}
+
+	return 0;
+}
+
+static int reg_rw_sclk(struct fw_ohci *ohci, int offset, u32 *data,
+		       bool can_sleep, bool read)
+{
+	unsigned long flags;
+	int i, ret;
+
+	for (i =3D 0; ; i++) {
+		spin_lock_irqsave(&ohci->sclk_domain_reg_lock, flags);
+		if (read)
+			*data =3D reg_read(ohci, offset);
+		else
+			reg_write(ohci, offset, *data);
+		ret =3D check_reg_access_fail(ohci);
+		spin_unlock_irqrestore(&ohci->sclk_domain_reg_lock, flags);
+
+		if (ret !=3D -EAGAIN)
+			return ret;
+		if (i =3D=3D 20)
+			break;
+		if (can_sleep)
+			msleep(50);
+	}
+	dev_err(ohci->card.device, "SClk is off, cannot %s register 0x%03x\n",
+		read ? "read" : "write", offset);
+
+	return ret;
+}
+
+/* accessors for registers in SCLK domain, for use in atomic contexts */
+
+static int reg_read_sclk(struct fw_ohci *ohci, int offset, u32 *data)
+{
+	return reg_rw_sclk(ohci, offset, data, false, true);
+}
+
+static int reg_write_sclk(struct fw_ohci *ohci, int offset, u32 data)
+{
+	return reg_rw_sclk(ohci, offset, &data, false, false);
+}
+
+static int reg_write_sclk_flush(struct fw_ohci *ohci, int offset, u32 data)
+{
+	/* Just for documentation. reg_rw_sclk() implies flush_write(). */
+	return reg_rw_sclk(ohci, offset, &data, false, false);
+}
+
+/* accessors for registers in SCLK domain, for use in process contexts */
+
+static int reg_read_sclk_wait(struct fw_ohci *ohci, int offset, u32 *data)
+{
+	return reg_rw_sclk(ohci, offset, data, true, true);
+}
+
+static int reg_write_sclk_wait(struct fw_ohci *ohci, int offset, u32 data)
+{
+	return reg_rw_sclk(ohci, offset, &data, true, false);
+}
+
 /*
  * Beware!  read_phy_reg(), write_phy_reg(), update_phy_reg(), and
  * read_paged_phy_reg() require the caller to hold ohci->phy_reg_mutex.
@@ -545,13 +620,16 @@ static inline void flush_writes(const st
 static int read_phy_reg(struct fw_ohci *ohci, int addr)
 {
 	u32 val;
-	int i;
+	int i, ret;
=20
-	reg_write(ohci, OHCI1394_PhyControl, OHCI1394_PhyControl_Read(addr));
+	ret =3D reg_write_sclk_wait(ohci, OHCI1394_PhyControl,
+				  OHCI1394_PhyControl_Read(addr));
+	if (ret < 0)
+		return ret;
 	for (i =3D 0; i < 3 + 100; i++) {
-		val =3D reg_read(ohci, OHCI1394_PhyControl);
-		if (!~val)
-			return -ENODEV; /* Card was ejected. */
+		ret =3D reg_read_sclk_wait(ohci, OHCI1394_PhyControl, &val);
+		if (ret < 0)
+			return ret;
=20
 		if (val & OHCI1394_PhyControl_ReadDone)
 			return OHCI1394_PhyControl_ReadData(val);
@@ -568,16 +646,18 @@ static int read_phy_reg(struct fw_ohci *
 	return -EBUSY;
 }
=20
-static int write_phy_reg(const struct fw_ohci *ohci, int addr, u32 val)
+static int write_phy_reg(struct fw_ohci *ohci, int addr, u32 val)
 {
-	int i;
+	int i, ret;
=20
-	reg_write(ohci, OHCI1394_PhyControl,
-		  OHCI1394_PhyControl_Write(addr, val));
+	ret =3D reg_write_sclk_wait(ohci, OHCI1394_PhyControl,
+				  OHCI1394_PhyControl_Write(addr, val));
+	if (ret < 0)
+		return ret;
 	for (i =3D 0; i < 3 + 100; i++) {
-		val =3D reg_read(ohci, OHCI1394_PhyControl);
-		if (!~val)
-			return -ENODEV; /* Card was ejected. */
+		ret =3D reg_read_sclk_wait(ohci, OHCI1394_PhyControl, &val);
+		if (ret < 0)
+			return ret;
=20
 		if (!(val & OHCI1394_PhyControl_WritePending))
 			return 0;
@@ -1207,13 +1287,22 @@ static struct descriptor *context_get_de
 static void context_run(struct context *ctx, u32 extra)
 {
 	struct fw_ohci *ohci =3D ctx->ohci;
+	int regs_base =3D ctx->regs;
=20
-	reg_write(ohci, COMMAND_PTR(ctx->regs),
+	reg_write(ohci, COMMAND_PTR(regs_base),
 		  le32_to_cpu(ctx->last->branch_address));
-	reg_write(ohci, CONTROL_CLEAR(ctx->regs), ~0);
-	reg_write(ohci, CONTROL_SET(ctx->regs), CONTEXT_RUN | extra);
+
+	if (regs_base < OHCI1394_IsoRcvContextBase(0)) {
+		reg_write(ohci, CONTROL_CLEAR(regs_base), ~0);
+		reg_write(ohci, CONTROL_SET(regs_base), CONTEXT_RUN | extra);
+		flush_writes(ohci);
+	} else {
+		if (reg_write_sclk(ohci, CONTROL_CLEAR(regs_base), ~0) =3D=3D 0)
+			reg_write_sclk_flush(ohci, CONTROL_SET(regs_base),
+					     CONTEXT_RUN | extra);
+		/* FIXME handle regAccessFail? */
+	}
 	ctx->running =3D true;
-	flush_writes(ohci);
 }
=20
 static void context_append(struct context *ctx,
@@ -1234,17 +1323,30 @@ static void context_append(struct contex
 static void context_stop(struct context *ctx)
 {
 	struct fw_ohci *ohci =3D ctx->ohci;
+	int i, ret, regs_base =3D ctx->regs;
 	u32 reg;
-	int i;
=20
-	reg_write(ohci, CONTROL_CLEAR(ctx->regs), CONTEXT_RUN);
+	if (regs_base < OHCI1394_IsoRcvContextBase(0))
+		reg_write(ohci, CONTROL_CLEAR(regs_base), CONTEXT_RUN);
+	else
+		reg_write_sclk(ohci, CONTROL_CLEAR(regs_base), CONTEXT_RUN);
 	ctx->running =3D false;
=20
 	for (i =3D 0; i < 1000; i++) {
-		reg =3D reg_read(ohci, CONTROL_SET(ctx->regs));
+		if (regs_base < OHCI1394_IsoRcvContextBase(0)) {
+			reg =3D reg_read(ohci, CONTROL_SET(regs_base));
+			if (!~reg)
+				return;
+		} else {
+			ret =3D reg_read_sclk(ohci, CONTROL_SET(regs_base), &reg);
+			if (ret =3D=3D -ENODEV)
+				return;
+			if (ret < 0)
+				reg =3D ~0;
+		}
+
 		if ((reg & CONTEXT_ACTIVE) =3D=3D 0)
 			return;
-
 		if (i)
 			udelay(10);
 	}
@@ -1522,7 +1624,8 @@ static void handle_local_lock(struct fw_
 	struct fw_packet response;
 	int tcode, length, ext_tcode, sel, try;
 	__be32 *payload, lock_old;
-	u32 lock_arg, lock_data;
+	u32 lock_arg, lock_data, reg;
+	unsigned long flags;
=20
 	tcode =3D HEADER_GET_TCODE(packet->header[0]);
 	length =3D HEADER_GET_DATA_LENGTH(packet->header[3]);
@@ -1542,24 +1645,35 @@ static void handle_local_lock(struct fw_
 		goto out;
 	}
=20
+	spin_lock_irqsave(&ohci->sclk_domain_reg_lock, flags);
+
 	sel =3D (csr - CSR_BUS_MANAGER_ID) / 4;
 	reg_write(ohci, OHCI1394_CSRData, lock_data);
 	reg_write(ohci, OHCI1394_CSRCompareData, lock_arg);
 	reg_write(ohci, OHCI1394_CSRControl, sel);
=20
-	for (try =3D 0; try < 20; try++)
-		if (reg_read(ohci, OHCI1394_CSRControl) & 0x80000000) {
-			lock_old =3D cpu_to_be32(reg_read(ohci,
-							OHCI1394_CSRData));
+	for (try =3D 0; try < 20; try++) {
+		reg =3D reg_read(ohci, OHCI1394_CSRControl);
+		if (check_reg_access_fail(ohci))
+			break;
+
+		if (reg & OHCI1394_CSRControl_csrDone) {
+			lock_old =3D cpu_to_be32(reg_read(ohci, OHCI1394_CSRData));
+			if (check_reg_access_fail(ohci))
+				break;
+
 			fw_fill_response(&response, packet->header,
 					 RCODE_COMPLETE,
 					 &lock_old, sizeof(lock_old));
-			goto out;
+			goto out_unlock;
 		}
+	}
=20
 	dev_err(ohci->card.device, "swap not done (CSR lock timeout)\n");
 	fw_fill_response(&response, packet->header, RCODE_BUSY, NULL, 0);
=20
+ out_unlock:
+	spin_unlock_irqrestore(&ohci->sclk_domain_reg_lock, flags);
  out:
 	fw_core_handle_response(&ohci->card, &response);
 }
@@ -1630,7 +1744,10 @@ static void detect_dead_context(struct f
 {
 	u32 ctl;
=20
-	ctl =3D reg_read(ohci, CONTROL_SET(regs));
+	if (regs < OHCI1394_IsoRcvContextBase(0))
+		ctl =3D reg_read(ohci, CONTROL_SET(regs));
+	else if (reg_read_sclk(ohci, CONTROL_SET(regs), &ctl) < 0)
+		ctl =3D 0;
 	if (ctl & CONTEXT_DEAD)
 		dev_err(ohci->card.device,
 			"DMA context %s has stopped, error code: %s\n",
@@ -1687,7 +1804,7 @@ static u32 cycle_timer_ticks(u32 cycle_t
  * error.  (A PCI read should take at least 20 ticks of the 24.576 MHz tim=
er to
  * execute, so we have enough precision to compute the ratio of the differ=
ences.)
  */
-static u32 get_cycle_time(struct fw_ohci *ohci)
+static u32 __get_cycle_time(struct fw_ohci *ohci)
 {
 	u32 c0, c1, c2;
 	u32 t0, t1, t2;
@@ -1717,20 +1834,47 @@ static u32 get_cycle_time(struct fw_ohci
 	return c2;
 }
=20
+static int get_cycle_time(struct fw_ohci *ohci, u32 *value)
+{
+	unsigned long flags;
+	int i, ret;
+
+	for (i =3D 0; i < 20; i++) {
+		spin_lock_irqsave(&ohci->sclk_domain_reg_lock, flags);
+		*value =3D __get_cycle_time(ohci);
+		ret =3D check_reg_access_fail(ohci);
+		spin_unlock_irqrestore(&ohci->sclk_domain_reg_lock, flags);
+
+		if (ret !=3D -EAGAIN)
+			return ret;
+	}
+	dev_err(ohci->card.device, "SClk is off, cannot read cycle timer\n");
+
+	return ret;
+}
+
 /*
  * This function has to be called at least every 64 seconds.  The bus_time
  * field stores not only the upper 25 bits of the BUS_TIME register but al=
so
  * the most significant bit of the cycle timer in bit 6 so that we can det=
ect
  * changes in this bit.
  */
-static u32 update_bus_time(struct fw_ohci *ohci)
+static int update_bus_time(struct fw_ohci *ohci, u32 *value)
 {
-	u32 cycle_time_seconds =3D get_cycle_time(ohci) >> 25;
+	u32 cycle_time, cycle_time_seconds;
+	int ret;
+
+	ret =3D get_cycle_time(ohci, &cycle_time);
+	if (ret < 0)
+		return ret;
=20
+	cycle_time_seconds =3D cycle_time >> 25;
 	if ((ohci->bus_time & 0x40) !=3D (cycle_time_seconds & 0x40))
 		ohci->bus_time +=3D 0x40;
+	if (value)
+		*value =3D ohci->bus_time | cycle_time_seconds;
=20
-	return ohci->bus_time | cycle_time_seconds;
+	return 0;
 }
=20
 static int get_status_for_port(struct fw_ohci *ohci, int port_index)
@@ -1778,11 +1922,13 @@ static int get_self_id_pos(struct fw_ohc
  */
 static int find_and_insert_self_id(struct fw_ohci *ohci, int self_id_count)
 {
-	int reg, i, pos, status;
+	int ret, i, pos, status;
 	/* link active 1, speed 3, bridge 0, contender 1, more packets 0 */
-	u32 self_id =3D 0x8040c800;
+	u32 reg, self_id =3D 0x8040c800;
=20
-	reg =3D reg_read(ohci, OHCI1394_NodeID);
+	ret =3D reg_read_sclk_wait(ohci, OHCI1394_NodeID, &reg);
+	if (ret < 0)
+		return ret;
 	if (!(reg & OHCI1394_NodeID_idValid)) {
 		dev_notice(ohci->card.device,
 			   "node ID not valid, new bus reset in progress\n");
@@ -1829,7 +1975,8 @@ static void bus_reset_work(struct work_s
 	dma_addr_t free_rom_bus =3D 0;
 	bool is_new_root;
=20
-	reg =3D reg_read(ohci, OHCI1394_NodeID);
+	if (reg_read_sclk_wait(ohci, OHCI1394_NodeID, &reg) < 0)
+		return;
 	if (!(reg & OHCI1394_NodeID_idValid)) {
 		dev_notice(ohci->card.device,
 			   "node ID not valid, new bus reset in progress\n");
@@ -1844,8 +1991,8 @@ static void bus_reset_work(struct work_s
=20
 	is_new_root =3D (reg & OHCI1394_NodeID_root) !=3D 0;
 	if (!(ohci->is_root && is_new_root))
-		reg_write(ohci, OHCI1394_LinkControlSet,
-			  OHCI1394_LinkControl_cycleMaster);
+		reg_write_sclk_wait(ohci, OHCI1394_LinkControlSet,
+				    OHCI1394_LinkControl_cycleMaster);
 	ohci->is_root =3D is_new_root;
=20
 	reg =3D reg_read(ohci, OHCI1394_SelfIDCount);
@@ -1987,8 +2134,8 @@ static void bus_reset_work(struct work_s
 	}
=20
 #ifdef CONFIG_FIREWIRE_OHCI_REMOTE_DMA
-	reg_write(ohci, OHCI1394_PhyReqFilterHiSet, ~0);
-	reg_write(ohci, OHCI1394_PhyReqFilterLoSet, ~0);
+	reg_write_sclk(ohci, OHCI1394_PhyReqFilterHiSet, ~0);
+	reg_write_sclk(ohci, OHCI1394_PhyReqFilterLoSet, ~0);
 #endif
=20
 	spin_unlock_irqrestore(&ohci->lock, flags);
@@ -2063,9 +2210,6 @@ static irqreturn_t irq_handler(int irq,
 		}
 	}
=20
-	if (unlikely(event & OHCI1394_regAccessFail))
-		dev_err(ohci->card.device, "register access failure\n");
-
 	if (unlikely(event & OHCI1394_postedWriteErr)) {
 		reg_read(ohci, OHCI1394_PostedWriteAddressHi);
 		reg_read(ohci, OHCI1394_PostedWriteAddressLo);
@@ -2079,8 +2223,8 @@ static irqreturn_t irq_handler(int irq,
 		if (printk_ratelimit())
 			dev_notice(ohci->card.device,
 				   "isochronous cycle too long\n");
-		reg_write(ohci, OHCI1394_LinkControlSet,
-			  OHCI1394_LinkControl_cycleMaster);
+		reg_write_sclk(ohci, OHCI1394_LinkControlSet,
+			       OHCI1394_LinkControl_cycleMaster);
 	}
=20
 	if (unlikely(event & OHCI1394_cycleInconsistent)) {
@@ -2100,7 +2244,7 @@ static irqreturn_t irq_handler(int irq,
=20
 	if (event & OHCI1394_cycle64Seconds) {
 		spin_lock(&ohci->lock);
-		update_bus_time(ohci);
+		update_bus_time(ohci, NULL);
 		spin_unlock(&ohci->lock);
 	} else
 		flush_writes(ohci);
@@ -2215,7 +2359,7 @@ static int ohci_enable(struct fw_card *c
 {
 	struct fw_ohci *ohci =3D fw_ohci(card);
 	struct pci_dev *dev =3D to_pci_dev(card->device);
-	u32 lps, seconds, version, irqs;
+	u32 lps, seconds, version, irqs, reg;
 	int i, ret;
=20
 	if (software_reset(ohci)) {
@@ -2246,6 +2390,7 @@ static int ohci_enable(struct fw_card *c
 		dev_err(card->device, "failed to set Link Power Status\n");
 		return -EIO;
 	}
+	reg_write(ohci, OHCI1394_IntEventClear, OHCI1394_regAccessFail);
=20
 	if (ohci->quirks & QUIRK_TI_SLLZ059) {
 		ret =3D probe_tsb41ba3d(ohci);
@@ -2261,9 +2406,11 @@ static int ohci_enable(struct fw_card *c
 		  OHCI1394_HCControl_noByteSwapData);
=20
 	reg_write(ohci, OHCI1394_SelfIDBuffer, ohci->self_id_bus);
-	reg_write(ohci, OHCI1394_LinkControlSet,
-		  OHCI1394_LinkControl_cycleTimerEnable |
-		  OHCI1394_LinkControl_cycleMaster);
+	ret =3D reg_write_sclk_wait(ohci, OHCI1394_LinkControlSet,
+				  OHCI1394_LinkControl_cycleTimerEnable |
+				  OHCI1394_LinkControl_cycleMaster);
+	if (ret < 0)
+		return ret;
=20
 	reg_write(ohci, OHCI1394_ATRetries,
 		  OHCI1394_MAX_AT_REQ_RETRIES |
@@ -2272,8 +2419,11 @@ static int ohci_enable(struct fw_card *c
 		  (200 << 16));
=20
 	seconds =3D lower_32_bits(get_seconds());
-	reg_write(ohci, OHCI1394_IsochronousCycleTimer, seconds << 25);
 	ohci->bus_time =3D seconds & ~0x3f;
+	ret =3D reg_write_sclk_wait(ohci, OHCI1394_IsochronousCycleTimer,
+				  seconds << 25);
+	if (ret < 0)
+		return ret;
=20
 	version =3D reg_read(ohci, OHCI1394_Version) & 0x00ff00ff;
 	if (version >=3D OHCI_VERSION_1_1) {
@@ -2283,9 +2433,16 @@ static int ohci_enable(struct fw_card *c
 	}
=20
 	/* Get implemented bits of the priority arbitration request counter. */
-	reg_write(ohci, OHCI1394_FairnessControl, 0x3f);
-	ohci->pri_req_max =3D reg_read(ohci, OHCI1394_FairnessControl) & 0x3f;
-	reg_write(ohci, OHCI1394_FairnessControl, 0);
+	ret =3D reg_write_sclk_wait(ohci, OHCI1394_FairnessControl, 0x3f);
+	if (ret < 0)
+		return ret;
+	ret =3D reg_read_sclk_wait(ohci, OHCI1394_FairnessControl, &reg);
+	if (ret < 0)
+		return ret;
+	ret =3D reg_write_sclk_wait(ohci, OHCI1394_FairnessControl, 0);
+	if (ret < 0)
+		return ret;
+	ohci->pri_req_max =3D reg & 0x3f;
 	card->priority_budget_implemented =3D ohci->pri_req_max !=3D 0;
=20
 	reg_write(ohci, OHCI1394_PhyUpperBound, 0x00010000);
@@ -2345,24 +2502,20 @@ static int ohci_enable(struct fw_card *c
 		  be32_to_cpu(ohci->next_config_rom[2]));
 	reg_write(ohci, OHCI1394_ConfigROMmap, ohci->next_config_rom_bus);
=20
-	reg_write(ohci, OHCI1394_AsReqFilterHiSet, 0x80000000);
+	ret =3D reg_write_sclk_wait(ohci, OHCI1394_AsReqFilterHiSet, 0x80000000);
+	if (ret < 0)
+		goto out;
=20
 	if (!(ohci->quirks & QUIRK_NO_MSI))
 		pci_enable_msi(dev);
-	if (request_irq(dev->irq, irq_handler,
-			pci_dev_msi_enabled(dev) ? 0 : IRQF_SHARED,
-			ohci_driver_name, ohci)) {
+	ret =3D request_irq(dev->irq, irq_handler,
+			  pci_dev_msi_enabled(dev) ? 0 : IRQF_SHARED,
+			  ohci_driver_name, ohci);
+	if (ret < 0) {
 		dev_err(card->device, "failed to allocate interrupt %d\n",
 			dev->irq);
 		pci_disable_msi(dev);
-
-		if (config_rom) {
-			dma_free_coherent(ohci->card.device, CONFIG_ROM_SIZE,
-					  ohci->next_config_rom,
-					  ohci->next_config_rom_bus);
-			ohci->next_config_rom =3D NULL;
-		}
-		return -EIO;
+		goto out;
 	}
=20
 	irqs =3D	OHCI1394_reqTxComplete | OHCI1394_respTxComplete |
@@ -2370,7 +2523,6 @@ static int ohci_enable(struct fw_card *c
 		OHCI1394_isochTx | OHCI1394_isochRx |
 		OHCI1394_postedWriteErr |
 		OHCI1394_selfIDComplete |
-		OHCI1394_regAccessFail |
 		OHCI1394_cycle64Seconds |
 		OHCI1394_cycleInconsistent |
 		OHCI1394_unrecoverableError |
@@ -2384,9 +2536,11 @@ static int ohci_enable(struct fw_card *c
 		  OHCI1394_HCControl_linkEnable |
 		  OHCI1394_HCControl_BIBimageValid);
=20
-	reg_write(ohci, OHCI1394_LinkControlSet,
-		  OHCI1394_LinkControl_rcvSelfID |
-		  OHCI1394_LinkControl_rcvPhyPkt);
+	ret =3D reg_write_sclk_wait(ohci, OHCI1394_LinkControlSet,
+				  OHCI1394_LinkControl_rcvSelfID |
+				  OHCI1394_LinkControl_rcvPhyPkt);
+	if (ret < 0)
+		goto out;
=20
 	ar_context_run(&ohci->ar_request_ctx);
 	ar_context_run(&ohci->ar_response_ctx);
@@ -2397,6 +2551,14 @@ static int ohci_enable(struct fw_card *c
 	fw_schedule_bus_reset(&ohci->card, false, true);
=20
 	return 0;
+ out:
+	if (config_rom) {
+		dma_free_coherent(ohci->card.device, CONFIG_ROM_SIZE,
+				  ohci->next_config_rom,
+				  ohci->next_config_rom_bus);
+		ohci->next_config_rom =3D NULL;
+	}
+	return ret;
 }
=20
 static int ohci_set_config_rom(struct fw_card *card,
@@ -2537,7 +2699,7 @@ static int ohci_enable_phys_dma(struct f
 #else
 	struct fw_ohci *ohci =3D fw_ohci(card);
 	unsigned long flags;
-	int n, ret =3D 0;
+	int n, ret;
=20
 	/*
 	 * FIXME:  Make sure this bitmask is cleared when we clear the busReset
@@ -2558,11 +2720,11 @@ static int ohci_enable_phys_dma(struct f
=20
 	n =3D (node_id & 0xffc0) =3D=3D LOCAL_BUS ? node_id & 0x3f : 63;
 	if (n < 32)
-		reg_write(ohci, OHCI1394_PhyReqFilterLoSet, 1 << n);
+		ret =3D reg_write_sclk_flush(ohci, OHCI1394_PhyReqFilterLoSet,
+					   1 << n);
 	else
-		reg_write(ohci, OHCI1394_PhyReqFilterHiSet, 1 << (n - 32));
-
-	flush_writes(ohci);
+		ret =3D reg_write_sclk_flush(ohci, OHCI1394_PhyReqFilterHiSet,
+					   1 << (n - 32));
  out:
 	spin_unlock_irqrestore(&ohci->lock, flags);
=20
@@ -2570,31 +2732,37 @@ static int ohci_enable_phys_dma(struct f
 #endif /* CONFIG_FIREWIRE_OHCI_REMOTE_DMA */
 }
=20
-static u32 ohci_read_csr(struct fw_card *card, int csr_offset)
+static int ohci_read_csr(struct fw_card *card, int csr_offset, u32 *value)
 {
 	struct fw_ohci *ohci =3D fw_ohci(card);
 	unsigned long flags;
-	u32 value;
+	u32 tmp;
+	int ret;
=20
 	switch (csr_offset) {
 	case CSR_STATE_CLEAR:
 	case CSR_STATE_SET:
-		if (ohci->is_root &&
-		    (reg_read(ohci, OHCI1394_LinkControlSet) &
-		     OHCI1394_LinkControl_cycleMaster))
-			value =3D CSR_STATE_BIT_CMSTR;
-		else
-			value =3D 0;
+		if (ohci->is_root) {
+			ret =3D reg_read_sclk(ohci, OHCI1394_LinkControlSet, &tmp);
+			*value =3D tmp & OHCI1394_LinkControl_cycleMaster ?
+				 CSR_STATE_BIT_CMSTR : 0;
+		} else {
+			ret =3D 0;
+			*value =3D 0;
+		}
 		if (ohci->csr_state_setclear_abdicate)
-			value |=3D CSR_STATE_BIT_ABDICATE;
-
-		return value;
+			*value |=3D CSR_STATE_BIT_ABDICATE;
+		break;
=20
 	case CSR_NODE_IDS:
-		return reg_read(ohci, OHCI1394_NodeID) << 16;
+		ret =3D reg_read_sclk(ohci, OHCI1394_NodeID, &tmp);
+		*value =3D tmp << 16;
+		ret =3D 0;
+		break;
=20
 	case CSR_CYCLE_TIME:
-		return get_cycle_time(ohci);
+		ret =3D get_cycle_time(ohci, value);
+		break;
=20
 	case CSR_BUS_TIME:
 		/*
@@ -2603,66 +2771,75 @@ static u32 ohci_read_csr(struct fw_card
 		 * better check here, too, if the bus time needs to be updated.
 		 */
 		spin_lock_irqsave(&ohci->lock, flags);
-		value =3D update_bus_time(ohci);
+		ret =3D update_bus_time(ohci, value);
 		spin_unlock_irqrestore(&ohci->lock, flags);
-		return value;
+		break;
=20
 	case CSR_BUSY_TIMEOUT:
-		value =3D reg_read(ohci, OHCI1394_ATRetries);
-		return (value >> 4) & 0x0ffff00f;
+		*value =3D (reg_read(ohci, OHCI1394_ATRetries) >> 4) & 0x0ffff00f;
+		ret =3D 0;
+		break;
=20
 	case CSR_PRIORITY_BUDGET:
-		return (reg_read(ohci, OHCI1394_FairnessControl) & 0x3f) |
-			(ohci->pri_req_max << 8);
+		ret =3D reg_read_sclk(ohci, OHCI1394_FairnessControl, &tmp);
+		*value =3D (tmp & 0x3f) | (ohci->pri_req_max << 8);
+		break;
=20
 	default:
 		WARN_ON(1);
-		return 0;
+		ret =3D -EINVAL;
+		break;
 	}
+
+	return ret;
 }
=20
-static void ohci_write_csr(struct fw_card *card, int csr_offset, u32 value)
+static int ohci_write_csr(struct fw_card *card, int csr_offset, u32 value)
 {
 	struct fw_ohci *ohci =3D fw_ohci(card);
 	unsigned long flags;
+	int ret;
=20
 	switch (csr_offset) {
 	case CSR_STATE_CLEAR:
-		if ((value & CSR_STATE_BIT_CMSTR) && ohci->is_root) {
-			reg_write(ohci, OHCI1394_LinkControlClear,
-				  OHCI1394_LinkControl_cycleMaster);
-			flush_writes(ohci);
-		}
-		if (value & CSR_STATE_BIT_ABDICATE)
+		if ((value & CSR_STATE_BIT_CMSTR) && ohci->is_root)
+			ret =3D reg_write_sclk_flush(ohci,
+					OHCI1394_LinkControlClear,
+					OHCI1394_LinkControl_cycleMaster);
+		else
+			ret =3D 0;
+		if (value & CSR_STATE_BIT_ABDICATE && ret =3D=3D 0)
 			ohci->csr_state_setclear_abdicate =3D false;
 		break;
=20
 	case CSR_STATE_SET:
-		if ((value & CSR_STATE_BIT_CMSTR) && ohci->is_root) {
-			reg_write(ohci, OHCI1394_LinkControlSet,
-				  OHCI1394_LinkControl_cycleMaster);
-			flush_writes(ohci);
-		}
-		if (value & CSR_STATE_BIT_ABDICATE)
+		if ((value & CSR_STATE_BIT_CMSTR) && ohci->is_root)
+			ret =3D reg_write_sclk_flush(ohci,
+					OHCI1394_LinkControlSet,
+					OHCI1394_LinkControl_cycleMaster);
+		else
+			ret =3D 0;
+		if (value & CSR_STATE_BIT_ABDICATE && ret =3D=3D 0)
 			ohci->csr_state_setclear_abdicate =3D true;
 		break;
=20
 	case CSR_NODE_IDS:
-		reg_write(ohci, OHCI1394_NodeID, value >> 16);
-		flush_writes(ohci);
+		ret =3D reg_write_sclk_flush(ohci, OHCI1394_NodeID, value >> 16);
 		break;
=20
 	case CSR_CYCLE_TIME:
-		reg_write(ohci, OHCI1394_IsochronousCycleTimer, value);
-		reg_write(ohci, OHCI1394_IntEventSet,
-			  OHCI1394_cycleInconsistent);
-		flush_writes(ohci);
+		ret =3D reg_write_sclk_flush(ohci,
+				OHCI1394_IsochronousCycleTimer, value);
+		if (ret =3D=3D 0)
+			reg_write(ohci, OHCI1394_IntEventSet,
+				  OHCI1394_cycleInconsistent);
 		break;
=20
 	case CSR_BUS_TIME:
 		spin_lock_irqsave(&ohci->lock, flags);
 		ohci->bus_time =3D (ohci->bus_time & 0x7f) | (value & ~0x7f);
 		spin_unlock_irqrestore(&ohci->lock, flags);
+		ret =3D 0;
 		break;
=20
 	case CSR_BUSY_TIMEOUT:
@@ -2670,17 +2847,21 @@ static void ohci_write_csr(struct fw_car
 			((value & 0xf) << 8) | ((value & 0x0ffff000) << 4);
 		reg_write(ohci, OHCI1394_ATRetries, value);
 		flush_writes(ohci);
+		ret =3D 0;
 		break;
=20
 	case CSR_PRIORITY_BUDGET:
-		reg_write(ohci, OHCI1394_FairnessControl, value & 0x3f);
-		flush_writes(ohci);
+		ret =3D reg_write_sclk_flush(ohci, OHCI1394_FairnessControl,
+					   value & 0x3f);
 		break;
=20
 	default:
 		WARN_ON(1);
+		ret =3D -EINVAL;
 		break;
 	}
+
+	return ret;
 }
=20
 static void flush_iso_completions(struct iso_context *ctx)
@@ -2872,16 +3053,23 @@ static int handle_it_packet(struct conte
 	return 1;
 }
=20
-static void set_multichannel_mask(struct fw_ohci *ohci, u64 channels)
+static int set_multichannel_mask(struct fw_ohci *ohci, u64 channels)
 {
 	u32 hi =3D channels >> 32, lo =3D channels;
+	unsigned long flags;
+	int ret;
=20
+	spin_lock_irqsave(&ohci->sclk_domain_reg_lock, flags);
 	reg_write(ohci, OHCI1394_IRMultiChanMaskHiClear, ~hi);
 	reg_write(ohci, OHCI1394_IRMultiChanMaskLoClear, ~lo);
 	reg_write(ohci, OHCI1394_IRMultiChanMaskHiSet, hi);
 	reg_write(ohci, OHCI1394_IRMultiChanMaskLoSet, lo);
-	mmiowb();
-	ohci->mc_channels =3D channels;
+	ret =3D check_reg_access_fail(ohci);
+	if (ret =3D=3D 0)
+		ohci->mc_channels =3D channels;
+	spin_unlock_irqrestore(&ohci->sclk_domain_reg_lock, flags);
+
+	return ret;
 }
=20
 static struct fw_iso_context *ohci_allocate_iso_context(struct fw_card *ca=
rd,
@@ -2956,12 +3144,16 @@ static struct fw_iso_context *ohci_alloc
 		goto out_with_header;
=20
 	if (type =3D=3D FW_ISO_CONTEXT_RECEIVE_MULTICHANNEL) {
-		set_multichannel_mask(ohci, 0);
 		ctx->mc_completed =3D 0;
+		ret =3D set_multichannel_mask(ohci, 0);
+		if (ret < 0)
+			goto out_with_context;
 	}
=20
 	return &ctx->base;
=20
+ out_with_context:
+	context_release(&ctx->context);
  out_with_header:
 	free_page((unsigned long)ctx->header);
  out:
@@ -3412,12 +3604,20 @@ static int ohci_queue_iso(struct fw_iso_
 	return ret;
 }
=20
-static void ohci_flush_queue_iso(struct fw_iso_context *base)
+static int ohci_flush_queue_iso(struct fw_iso_context *base)
 {
 	struct context *ctx =3D
 			&container_of(base, struct iso_context, base)->context;
+	int ret, regs_base =3D ctx->regs;
=20
-	reg_write(ctx->ohci, CONTROL_SET(ctx->regs), CONTEXT_WAKE);
+	if (regs_base < OHCI1394_IsoRcvContextBase(0)) {
+		ret =3D 0;
+		reg_write(ctx->ohci, CONTROL_SET(regs_base), CONTEXT_WAKE);
+	} else {
+		ret =3D reg_write_sclk(ctx->ohci, CONTROL_SET(regs_base),
+				     CONTEXT_WAKE);
+	}
+	return ret;
 }
=20
 static int ohci_flush_iso_completions(struct fw_iso_context *base)
@@ -3539,6 +3739,7 @@ static int __devinit pci_probe(struct pc
 	pci_set_drvdata(dev, ohci);
=20
 	spin_lock_init(&ohci->lock);
+	spin_lock_init(&ohci->sclk_domain_reg_lock);
 	mutex_init(&ohci->phy_reg_mutex);
=20
 	INIT_WORK(&ohci->bus_reset_work, bus_reset_work);
--- a/drivers/firewire/ohci.h
+++ b/drivers/firewire/ohci.h
@@ -6,9 +6,10 @@
 #define OHCI1394_Version                      0x000
 #define OHCI1394_GUID_ROM                     0x004
 #define OHCI1394_ATRetries                    0x008
-#define OHCI1394_CSRData                      0x00C
-#define OHCI1394_CSRCompareData               0x010
-#define OHCI1394_CSRControl                   0x014
+#define OHCI1394_CSRData                      0x00C	/* SCLK domain */
+#define OHCI1394_CSRCompareData               0x010	/* SCLK domain */
+#define OHCI1394_CSRControl                   0x014	/* SCLK domain */
+#define  OHCI1394_CSRControl_csrDone		0x80000000
 #define OHCI1394_ConfigROMhdr                 0x018
 #define OHCI1394_BusID                        0x01C
 #define OHCI1394_BusOptions                   0x020
@@ -31,10 +32,10 @@
 #define OHCI1394_SelfIDBuffer                 0x064
 #define OHCI1394_SelfIDCount                  0x068
 #define  OHCI1394_SelfIDCount_selfIDError	0x80000000
-#define OHCI1394_IRMultiChanMaskHiSet         0x070
-#define OHCI1394_IRMultiChanMaskHiClear       0x074
-#define OHCI1394_IRMultiChanMaskLoSet         0x078
-#define OHCI1394_IRMultiChanMaskLoClear       0x07C
+#define OHCI1394_IRMultiChanMaskHiSet         0x070	/* SCLK domain */
+#define OHCI1394_IRMultiChanMaskHiClear       0x074	/* SCLK domain */
+#define OHCI1394_IRMultiChanMaskLoSet         0x078	/* SCLK domain */
+#define OHCI1394_IRMultiChanMaskLoClear       0x07C	/* SCLK domain */
 #define OHCI1394_IntEventSet                  0x080
 #define OHCI1394_IntEventClear                0x084
 #define OHCI1394_IntMaskSet                   0x088
@@ -50,34 +51,34 @@
 #define OHCI1394_InitialBandwidthAvailable    0x0B0
 #define OHCI1394_InitialChannelsAvailableHi   0x0B4
 #define OHCI1394_InitialChannelsAvailableLo   0x0B8
-#define OHCI1394_FairnessControl              0x0DC
-#define OHCI1394_LinkControlSet               0x0E0
-#define OHCI1394_LinkControlClear             0x0E4
+#define OHCI1394_FairnessControl              0x0DC	/* SCLK domain */
+#define OHCI1394_LinkControlSet               0x0E0	/* SCLK domain */
+#define OHCI1394_LinkControlClear             0x0E4	/* SCLK domain */
 #define   OHCI1394_LinkControl_rcvSelfID	(1 << 9)
 #define   OHCI1394_LinkControl_rcvPhyPkt	(1 << 10)
 #define   OHCI1394_LinkControl_cycleTimerEnable	(1 << 20)
 #define   OHCI1394_LinkControl_cycleMaster	(1 << 21)
 #define   OHCI1394_LinkControl_cycleSource	(1 << 22)
-#define OHCI1394_NodeID                       0x0E8
+#define OHCI1394_NodeID                       0x0E8	/* SCLK domain */
 #define   OHCI1394_NodeID_idValid             0x80000000
 #define   OHCI1394_NodeID_root                0x40000000
 #define   OHCI1394_NodeID_nodeNumber          0x0000003f
 #define   OHCI1394_NodeID_busNumber           0x0000ffc0
-#define OHCI1394_PhyControl                   0x0EC
+#define OHCI1394_PhyControl                   0x0EC	/* SCLK domain */
 #define   OHCI1394_PhyControl_Read(addr)	(((addr) << 8) | 0x00008000)
 #define   OHCI1394_PhyControl_ReadDone		0x80000000
 #define   OHCI1394_PhyControl_ReadData(r)	(((r) & 0x00ff0000) >> 16)
 #define   OHCI1394_PhyControl_Write(addr, data)	(((addr) << 8) | (data) | =
0x00004000)
 #define   OHCI1394_PhyControl_WritePending	0x00004000
-#define OHCI1394_IsochronousCycleTimer        0x0F0
-#define OHCI1394_AsReqFilterHiSet             0x100
-#define OHCI1394_AsReqFilterHiClear           0x104
-#define OHCI1394_AsReqFilterLoSet             0x108
-#define OHCI1394_AsReqFilterLoClear           0x10C
-#define OHCI1394_PhyReqFilterHiSet            0x110
-#define OHCI1394_PhyReqFilterHiClear          0x114
-#define OHCI1394_PhyReqFilterLoSet            0x118
-#define OHCI1394_PhyReqFilterLoClear          0x11C
+#define OHCI1394_IsochronousCycleTimer        0x0F0	/* SCLK domain */
+#define OHCI1394_AsReqFilterHiSet             0x100	/* SCLK domain */
+#define OHCI1394_AsReqFilterHiClear           0x104	/* SCLK domain */
+#define OHCI1394_AsReqFilterLoSet             0x108	/* SCLK domain */
+#define OHCI1394_AsReqFilterLoClear           0x10C	/* SCLK domain */
+#define OHCI1394_PhyReqFilterHiSet            0x110	/* SCLK domain */
+#define OHCI1394_PhyReqFilterHiClear          0x114	/* SCLK domain */
+#define OHCI1394_PhyReqFilterLoSet            0x118	/* SCLK domain */
+#define OHCI1394_PhyReqFilterLoClear          0x11C	/* SCLK domain */
 #define OHCI1394_PhyUpperBound                0x120
=20
 #define OHCI1394_AsReqTrContextBase           0x180
@@ -108,8 +109,8 @@
=20
 /* Isochronous receive registers */
 #define OHCI1394_IsoRcvContextBase(n)         (0x400 + 32 * (n))
-#define OHCI1394_IsoRcvContextControlSet(n)   (0x400 + 32 * (n))
-#define OHCI1394_IsoRcvContextControlClear(n) (0x404 + 32 * (n))
+#define OHCI1394_IsoRcvContextControlSet(n)   (0x400 + 32 * (n)) /* SCLK d=
omain */
+#define OHCI1394_IsoRcvContextControlClear(n) (0x404 + 32 * (n)) /* SCLK d=
omain */
 #define OHCI1394_IsoRcvCommandPtr(n)          (0x40C + 32 * (n))
 #define OHCI1394_IsoRcvContextMatch(n)        (0x410 + 32 * (n))
=20
--- a/include/linux/firewire.h
+++ b/include/linux/firewire.h
@@ -425,7 +425,7 @@ int fw_iso_context_queue(struct fw_iso_c
 			 struct fw_iso_packet *packet,
 			 struct fw_iso_buffer *buffer,
 			 unsigned long payload);
-void fw_iso_context_queue_flush(struct fw_iso_context *ctx);
+int fw_iso_context_queue_flush(struct fw_iso_context *ctx);
 int fw_iso_context_flush_completions(struct fw_iso_context *ctx);
 int fw_iso_context_start(struct fw_iso_context *ctx,
 			 int cycle, int sync, int tags);


--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D-- -=3D-- ----=3D
http://arcgraph.de/sr/



