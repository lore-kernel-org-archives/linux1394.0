MIME-Version: 1.0
In-Reply-To: <20120402005747.5de68180@stein>
References: <20120402005747.5de68180@stein>
Date: Mon, 2 Apr 2012 22:16:01 +0800
Message-ID: <CACVXFVPydg5_BiRJV0Vwa1biXBkwd4_pqQ9yyqKU_+aq+bv12Q@mail.gmail.com>
Subject: Re: [PATCH] firewire: ohci: handle register access failure in SClk
	domain
From: Ming Lei <ming.lei@canonical.com>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, Marc Legris <marc.legris@canonical.com>
Cc: linux1394-devel@lists.sourceforge.net, Vianney <vidac2000@yahoo.fr>, Joel Bourrigaud <joel@bourrigaud.info>, =?ISO-8859-1?Q?Bj=F8rn_Forbord?= <bforbord@broadpark.no>, Nikita Kitaev <nikitakit@gmail.com>, Robrecht Dewaele <robrecht.dewaele@gmail.com>, Steve Kroon <kroon@sun.ac.za>, Nils Cant <nils@krash.be>, Klaus Pedersen <projectu@gmail.com>

2012/4/2 Stefan Richter <stefanr@s5r6.in-berlin.de>:
> One of the changes from OHCI-1394 v1.0 to v1.1 is that the PHY's SClk
> signal may sometimes not be present during normal operation, and
> accesses to certain registers fail then. =A0See OHCI-1394 v1.1 sections
> 1.4.1, 4., and 6.1.
>
> The specification does not tell us though how to recover from this
> condition.
>
> This patch adds a check for this condition at each and every register
> access within the SClk domain. =A0If the access failure is encountered,
> the access is retried 20 times in a busy loop in atomic contexts, or
> with 50 ms period (i.e. 1 second total retry time) in process contexts.
> If the failure persists, the error is passed up to higher layers. =A0For
> example, if loss of SClk persists when the controller is initialized or
> is woken up in PM resume, the controller is not enabled and the
> pci_probe or resume fails.
>
> Since some of the accesses are in performance sensitive paths, notably
> cycleTimer access in the interrupt handler, this patch should perhaps
> be followed up by an optimization for OHCI 1.0 controllers and maybe
> some known good OHCI 1.1 controllers which don't need the regAccessFail
> check, to skip the expensive MMIOs on them.
>
> regAccessFail has been seen with the following devices:
>
> Texas Instruments PCIxx21 FireWire + CardBus + flash memory card
> controller in a Toshiba Satellite:
> https://bugzilla.redhat.com/show_bug.cgi?id=3D608544
>
> O2 Micro FireWire + flash memory card controller in various Dell
> laptops:
> https://bugs.launchpad.net/ubuntu/+source/linux/+bug/801719
> https://bugs.launchpad.net/ubuntu/+source/linux/+bug/881688
> http://marc.info/?l=3Dlinux1394-devel&m=3D132309283531423
> http://marc.info/?l=3Dlinux1394-devel&m=3D132368567907469
> and several more reports.
>
> Pinnacle MovieBoard:
> http://git.kernel.org/?p=3Dlinux/kernel/git/torvalds/linux.git;a=3Dcommit=
;h=3D7f7e37115a8b
> http://marc.info/?l=3Dlinux1394-devel&m=3D130714243325962
>
> I don't have access to TI PCIxx21 and O2 Micro, hence tested this only
> on several good controllers which never raise regAccessFail and on the
> MovieBoard. =A0In case of the latter, the driver now detects the condition
> as intended but still end up in a lock-up due to an interrupt storm or
> even in a panic when SClk loss happens; so we need to keep the MovieBoard
> disabled for now.
>
> Tests on an affected Toshiba or Dell laptop would be much appreciated.

Marc, remember that you have the Dell laptop at hand, so could you help
to do the test? If yes, I can build a kernel package on upstream kernel
with Stefan's patch and send the link to you.

> My hope is that their PM resume problem is fixed by the access retries
> with pauses until SClk is on in ohci_enable.
>
> Cc: Ming Lei <ming.lei@canonical.com>
> Reported-by: Bj=F8rn Forbord <bforbord@broadpark.no>
> Reported-by: Joel Bourrigaud <joel@bourrigaud.info>
> Reported-by: Klaus Pedersen <projectu@gmail.com>
> Reported-by: Marc Legris <marc.legris@canonical.com>
> Reported-by: Michael Heutzwer
> Reported-by: Nikita Kitaev <nikitakit@gmail.com>
> Reported-by: Nils Cant <nils@krash.be>
> Reported-by: Robrecht Dewaele <robrecht.dewaele@gmail.com>
> Reported-by: Steve Kroon <kroon@sun.ac.za>
> Reported-by: Vianney <vidac2000@yahoo.fr>
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
> =A0drivers/firewire/core-card.c =A0 =A0 =A0 =A0| =A0 13 -
> =A0drivers/firewire/core-cdev.c =A0 =A0 =A0 =A0| =A0 =A04
> =A0drivers/firewire/core-iso.c =A0 =A0 =A0 =A0 | =A0 =A04
> =A0drivers/firewire/core-transaction.c | =A0 26 +-
> =A0drivers/firewire/core.h =A0 =A0 =A0 =A0 =A0 =A0 | =A0 =A06
> =A0drivers/firewire/net.c =A0 =A0 =A0 =A0 =A0 =A0 =A0| =A0 =A04
> =A0drivers/firewire/ohci.c =A0 =A0 =A0 =A0 =A0 =A0 | =A0459 +++++++++++++=
+++++++--------
> =A0drivers/firewire/ohci.h =A0 =A0 =A0 =A0 =A0 =A0 | =A0 47 ++-
> =A0include/linux/firewire.h =A0 =A0 =A0 =A0 =A0 =A0| =A0 =A02
> =A09 files changed, 385 insertions(+), 180 deletions(-)
>
> --- a/drivers/firewire/core-card.c
> +++ b/drivers/firewire/core-card.c
> @@ -607,10 +607,7 @@ static void dummy_send_request(struct fw
> =A0 =A0 =A0 =A0packet->callback(packet, card, RCODE_CANCELLED);
> =A0}
>
> -static void dummy_send_response(struct fw_card *card, struct fw_packet *=
packet)
> -{
> - =A0 =A0 =A0 packet->callback(packet, card, RCODE_CANCELLED);
> -}
> +#define dummy_send_response dummy_send_request
>
> =A0static int dummy_cancel_packet(struct fw_card *card, struct fw_packet =
*packet)
> =A0{
> @@ -646,15 +643,13 @@ static int dummy_queue_iso(struct fw_iso
> =A0 =A0 =A0 =A0return -ENODEV;
> =A0}
>
> -static void dummy_flush_queue_iso(struct fw_iso_context *ctx)
> -{
> -}
> -
> -static int dummy_flush_iso_completions(struct fw_iso_context *ctx)
> +static int dummy_flush_queue_iso(struct fw_iso_context *ctx)
> =A0{
> =A0 =A0 =A0 =A0return -ENODEV;
> =A0}
>
> +#define dummy_flush_iso_completions dummy_flush_queue_iso
> +
> =A0static const struct fw_card_driver dummy_driver_template =3D {
> =A0 =A0 =A0 =A0.read_phy_reg =A0 =A0 =A0 =A0 =A0 =3D dummy_read_phy_reg,
> =A0 =A0 =A0 =A0.update_phy_reg =A0 =A0 =A0 =A0 =3D dummy_update_phy_reg,
> --- a/drivers/firewire/core-cdev.c
> +++ b/drivers/firewire/core-cdev.c
> @@ -1185,11 +1185,11 @@ static int ioctl_get_cycle_timer2(struct
> =A0 =A0 =A0 =A0struct fw_card *card =3D client->device->card;
> =A0 =A0 =A0 =A0struct timespec ts =3D {0, 0};
> =A0 =A0 =A0 =A0u32 cycle_time;
> - =A0 =A0 =A0 int ret =3D 0;
> + =A0 =A0 =A0 int ret;
>
> =A0 =A0 =A0 =A0local_irq_disable();
>
> - =A0 =A0 =A0 cycle_time =3D card->driver->read_csr(card, CSR_CYCLE_TIME);
> + =A0 =A0 =A0 ret =3D card->driver->read_csr(card, CSR_CYCLE_TIME, &cycle=
_time);
>
> =A0 =A0 =A0 =A0switch (a->clk_id) {
> =A0 =A0 =A0 =A0case CLOCK_REALTIME: =A0 =A0 =A0getnstimeofday(&ts); =A0 =
=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 break;
> --- a/drivers/firewire/core-iso.c
> +++ b/drivers/firewire/core-iso.c
> @@ -186,9 +186,9 @@ int fw_iso_context_queue(struct fw_iso_c
> =A0}
> =A0EXPORT_SYMBOL(fw_iso_context_queue);
>
> -void fw_iso_context_queue_flush(struct fw_iso_context *ctx)
> +int fw_iso_context_queue_flush(struct fw_iso_context *ctx)
> =A0{
> - =A0 =A0 =A0 ctx->card->driver->flush_queue_iso(ctx);
> + =A0 =A0 =A0 return ctx->card->driver->flush_queue_iso(ctx);
> =A0}
> =A0EXPORT_SYMBOL(fw_iso_context_queue_flush);
>
> --- a/drivers/firewire/core-transaction.c
> +++ b/drivers/firewire/core-transaction.c
> @@ -1073,20 +1073,28 @@ static void handle_registers(struct fw_c
> =A0 =A0 =A0 =A0case CSR_CYCLE_TIME:
> =A0 =A0 =A0 =A0case CSR_BUS_TIME:
> =A0 =A0 =A0 =A0case CSR_BUSY_TIMEOUT:
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (tcode =3D=3D TCODE_READ_QUADLET_REQUEST)
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 *data =3D cpu_to_be32(card-=
>driver->read_csr(card, reg));
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 else if (tcode =3D=3D TCODE_WRITE_QUADLET_R=
EQUEST)
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 card->driver->write_csr(car=
d, reg, be32_to_cpu(*data));
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 else
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (tcode =3D=3D TCODE_READ_QUADLET_REQUEST=
) {
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (card->driver->read_csr(=
card, reg, payload) < 0)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 rcode =3D R=
CODE_CONFLICT_ERROR;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 else
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 cpu_to_be32=
s(payload);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 } else if (tcode =3D=3D TCODE_WRITE_QUADLET=
_REQUEST) {
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (card->driver->write_csr=
(card, reg,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0=
 =A0 =A0 =A0 =A0 =A0 =A0 =A0 be32_to_cpu(*data)) < 0)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 rcode =3D R=
CODE_CONFLICT_ERROR;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 } else {
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0rcode =3D RCODE_TYPE_ERROR;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 }
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0break;
>
> =A0 =A0 =A0 =A0case CSR_RESET_START:
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (tcode =3D=3D TCODE_WRITE_QUADLET_REQUES=
T)
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 card->driver->write_csr(car=
d, CSR_STATE_CLEAR,
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0=
 =A0 =A0 =A0 =A0 =A0 CSR_STATE_BIT_ABDICATE);
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 else
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (tcode =3D=3D TCODE_WRITE_QUADLET_REQUES=
T) {
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (card->driver->write_csr=
(card, CSR_STATE_CLEAR,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0=
 =A0 =A0 =A0 =A0 =A0 =A0 =A0 CSR_STATE_BIT_ABDICATE) < 0)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 rcode =3D R=
CODE_CONFLICT_ERROR;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 } else {
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0rcode =3D RCODE_TYPE_ERROR;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 }
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0break;
>
> =A0 =A0 =A0 =A0case CSR_SPLIT_TIMEOUT_HI:
> --- a/drivers/firewire/core.h
> +++ b/drivers/firewire/core.h
> @@ -86,8 +86,8 @@ struct fw_card_driver {
> =A0 =A0 =A0 =A0int (*enable_phys_dma)(struct fw_card *card,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 int node_id, =
int generation);
>
> - =A0 =A0 =A0 u32 (*read_csr)(struct fw_card *card, int csr_offset);
> - =A0 =A0 =A0 void (*write_csr)(struct fw_card *card, int csr_offset, u32=
 value);
> + =A0 =A0 =A0 int (*read_csr)(struct fw_card *card, int csr_offset, u32 *=
value);
> + =A0 =A0 =A0 int (*write_csr)(struct fw_card *card, int csr_offset, u32 =
value);
>
> =A0 =A0 =A0 =A0struct fw_iso_context *
> =A0 =A0 =A0 =A0(*allocate_iso_context)(struct fw_card *card,
> @@ -104,7 +104,7 @@ struct fw_card_driver {
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 struct fw_iso_buffer *buf=
fer,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 unsigned long payload);
>
> - =A0 =A0 =A0 void (*flush_queue_iso)(struct fw_iso_context *ctx);
> + =A0 =A0 =A0 int (*flush_queue_iso)(struct fw_iso_context *ctx);
>
> =A0 =A0 =A0 =A0int (*flush_iso_completions)(struct fw_iso_context *ctx);
>
> --- a/drivers/firewire/net.c
> +++ b/drivers/firewire/net.c
> @@ -880,8 +880,8 @@ static void fwnet_receive_broadcast(stru
> =A0 =A0 =A0 =A0spin_unlock_irqrestore(&dev->lock, flags);
>
> =A0 =A0 =A0 =A0if (retval >=3D 0)
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 fw_iso_context_queue_flush(dev->broadcast_r=
cv_context);
> - =A0 =A0 =A0 else
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 retval =3D fw_iso_context_queue_flush(dev->=
broadcast_rcv_context);
> + =A0 =A0 =A0 if (retval < 0)
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0dev_err(&dev->netdev->dev, "requeue failed=
\n");
> =A0}
>
> --- a/drivers/firewire/ohci.c
> +++ b/drivers/firewire/ohci.c
> @@ -202,6 +202,7 @@ struct fw_ohci {
> =A0 =A0 =A0 =A0 */
> =A0 =A0 =A0 =A0spinlock_t lock;
>
> + =A0 =A0 =A0 spinlock_t sclk_domain_reg_lock;
> =A0 =A0 =A0 =A0struct mutex phy_reg_mutex;
>
> =A0 =A0 =A0 =A0void *misc_buffer;
> @@ -360,7 +361,7 @@ static void log_irqs(struct fw_ohci *ohc
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0return;
>
> =A0 =A0 =A0 =A0dev_notice(ohci->card.device,
> - =A0 =A0 =A0 =A0 =A0 "IRQ %08x%s%s%s%s%s%s%s%s%s%s%s%s%s%s%s\n", evt,
> + =A0 =A0 =A0 =A0 =A0 "IRQ %08x%s%s%s%s%s%s%s%s%s%s%s%s%s%s\n", evt,
> =A0 =A0 =A0 =A0 =A0 =A0evt & OHCI1394_selfIDComplete =A0 =A0 =A0 ? " self=
ID" =A0 =A0 =A0 =A0 =A0 =A0 : "",
> =A0 =A0 =A0 =A0 =A0 =A0evt & OHCI1394_RQPkt =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0? " AR_req" =A0 =A0 =A0 =A0 =A0 =A0 : "",
> =A0 =A0 =A0 =A0 =A0 =A0evt & OHCI1394_RSPkt =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0? " AR_resp" =A0 =A0 =A0 =A0 =A0 =A0: "",
> @@ -372,7 +373,6 @@ static void log_irqs(struct fw_ohci *ohc
> =A0 =A0 =A0 =A0 =A0 =A0evt & OHCI1394_cycleTooLong =A0 =A0 =A0 =A0 ? " cy=
cleTooLong" =A0 =A0 =A0 : "",
> =A0 =A0 =A0 =A0 =A0 =A0evt & OHCI1394_cycle64Seconds =A0 =A0 =A0 ? " cycl=
e64Seconds" =A0 =A0 : "",
> =A0 =A0 =A0 =A0 =A0 =A0evt & OHCI1394_cycleInconsistent =A0 =A0? " cycleI=
nconsistent" =A0: "",
> - =A0 =A0 =A0 =A0 =A0 evt & OHCI1394_regAccessFail =A0 =A0 =A0 =A0? " reg=
AccessFail" =A0 =A0 =A0: "",
> =A0 =A0 =A0 =A0 =A0 =A0evt & OHCI1394_unrecoverableError =A0 ? " unrecove=
rableError" : "",
> =A0 =A0 =A0 =A0 =A0 =A0evt & OHCI1394_busReset =A0 =A0 =A0 =A0 =A0 =A0 ? =
" busReset" =A0 =A0 =A0 =A0 =A0 : "",
> =A0 =A0 =A0 =A0 =A0 =A0evt & ~(OHCI1394_selfIDComplete | OHCI1394_RQPkt |
> @@ -380,8 +380,7 @@ static void log_irqs(struct fw_ohci *ohc
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0OHCI1394_respTxComplete | OHCI1394=
_isochRx |
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0OHCI1394_isochTx | OHCI1394_posted=
WriteErr |
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0OHCI1394_cycleTooLong | OHCI1394_c=
ycle64Seconds |
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 OHCI1394_cycleInconsistent |
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 OHCI1394_regAccessFail | OHCI1394_b=
usReset)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 OHCI1394_cycleInconsistent | OHCI13=
94_busReset)
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 =A0? " ?" =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0: "");
> =A0}
>
> @@ -520,14 +519,14 @@ static void log_ar_at_event(struct fw_oh
> =A0 =A0 =A0 =A0}
> =A0}
>
> -static inline void reg_write(const struct fw_ohci *ohci, int offset, u32=
 data)
> +static inline u32 reg_read(const struct fw_ohci *ohci, int offset)
> =A0{
> - =A0 =A0 =A0 writel(data, ohci->registers + offset);
> + =A0 =A0 =A0 return readl(ohci->registers + offset);
> =A0}
>
> -static inline u32 reg_read(const struct fw_ohci *ohci, int offset)
> +static inline void reg_write(const struct fw_ohci *ohci, int offset, u32=
 data)
> =A0{
> - =A0 =A0 =A0 return readl(ohci->registers + offset);
> + =A0 =A0 =A0 writel(data, ohci->registers + offset);
> =A0}
>
> =A0static inline void flush_writes(const struct fw_ohci *ohci)
> @@ -536,6 +535,82 @@ static inline void flush_writes(const st
> =A0 =A0 =A0 =A0reg_read(ohci, OHCI1394_Version);
> =A0}
>
> +/* caller must hold sclk_domain_reg_lock */
> +static int check_reg_access_fail(const struct fw_ohci *ohci)
> +{
> + =A0 =A0 =A0 u32 reg =3D reg_read(ohci, OHCI1394_IntEventSet);
> +
> + =A0 =A0 =A0 if (!~reg)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 return -ENODEV; /* Card was ejected. */
> +
> + =A0 =A0 =A0 if (reg & OHCI1394_regAccessFail) {
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 reg_write(ohci, OHCI1394_IntEventClear, OHC=
I1394_regAccessFail);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 /* Clear the bit before any other reg_write=
 in SCLK domain. */
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 mmiowb();
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 return -EAGAIN;
> + =A0 =A0 =A0 }
> +
> + =A0 =A0 =A0 return 0;
> +}
> +
> +static int reg_rw_sclk(struct fw_ohci *ohci, int offset, u32 *data,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0bool can_sleep, bool read)
> +{
> + =A0 =A0 =A0 unsigned long flags;
> + =A0 =A0 =A0 int i, ret;
> +
> + =A0 =A0 =A0 for (i =3D 0; ; i++) {
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 spin_lock_irqsave(&ohci->sclk_domain_reg_lo=
ck, flags);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (read)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 *data =3D reg_read(ohci, of=
fset);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 else
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 reg_write(ohci, offset, *da=
ta);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 ret =3D check_reg_access_fail(ohci);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 spin_unlock_irqrestore(&ohci->sclk_domain_r=
eg_lock, flags);
> +
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (ret !=3D -EAGAIN)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 return ret;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (i =3D=3D 20)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 break;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (can_sleep)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 msleep(50);
> + =A0 =A0 =A0 }
> + =A0 =A0 =A0 dev_err(ohci->card.device, "SClk is off, cannot %s register=
 0x%03x\n",
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 read ? "read" : "write", offset);
> +
> + =A0 =A0 =A0 return ret;
> +}
> +
> +/* accessors for registers in SCLK domain, for use in atomic contexts */
> +
> +static int reg_read_sclk(struct fw_ohci *ohci, int offset, u32 *data)
> +{
> + =A0 =A0 =A0 return reg_rw_sclk(ohci, offset, data, false, true);
> +}
> +
> +static int reg_write_sclk(struct fw_ohci *ohci, int offset, u32 data)
> +{
> + =A0 =A0 =A0 return reg_rw_sclk(ohci, offset, &data, false, false);
> +}
> +
> +static int reg_write_sclk_flush(struct fw_ohci *ohci, int offset, u32 da=
ta)
> +{
> + =A0 =A0 =A0 /* Just for documentation. reg_rw_sclk() implies flush_writ=
e(). */
> + =A0 =A0 =A0 return reg_rw_sclk(ohci, offset, &data, false, false);
> +}
> +
> +/* accessors for registers in SCLK domain, for use in process contexts */
> +
> +static int reg_read_sclk_wait(struct fw_ohci *ohci, int offset, u32 *dat=
a)
> +{
> + =A0 =A0 =A0 return reg_rw_sclk(ohci, offset, data, true, true);
> +}
> +
> +static int reg_write_sclk_wait(struct fw_ohci *ohci, int offset, u32 dat=
a)
> +{
> + =A0 =A0 =A0 return reg_rw_sclk(ohci, offset, &data, true, false);
> +}
> +
> =A0/*
> =A0* Beware! =A0read_phy_reg(), write_phy_reg(), update_phy_reg(), and
> =A0* read_paged_phy_reg() require the caller to hold ohci->phy_reg_mutex.
> @@ -545,13 +620,16 @@ static inline void flush_writes(const st
> =A0static int read_phy_reg(struct fw_ohci *ohci, int addr)
> =A0{
> =A0 =A0 =A0 =A0u32 val;
> - =A0 =A0 =A0 int i;
> + =A0 =A0 =A0 int i, ret;
>
> - =A0 =A0 =A0 reg_write(ohci, OHCI1394_PhyControl, OHCI1394_PhyControl_Re=
ad(addr));
> + =A0 =A0 =A0 ret =3D reg_write_sclk_wait(ohci, OHCI1394_PhyControl,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 OHCI139=
4_PhyControl_Read(addr));
> + =A0 =A0 =A0 if (ret < 0)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 return ret;
> =A0 =A0 =A0 =A0for (i =3D 0; i < 3 + 100; i++) {
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 val =3D reg_read(ohci, OHCI1394_PhyControl);
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (!~val)
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 return -ENODEV; /* Card was=
 ejected. */
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 ret =3D reg_read_sclk_wait(ohci, OHCI1394_P=
hyControl, &val);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (ret < 0)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 return ret;
>
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0if (val & OHCI1394_PhyControl_ReadDone)
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0return OHCI1394_PhyControl=
_ReadData(val);
> @@ -568,16 +646,18 @@ static int read_phy_reg(struct fw_ohci *
> =A0 =A0 =A0 =A0return -EBUSY;
> =A0}
>
> -static int write_phy_reg(const struct fw_ohci *ohci, int addr, u32 val)
> +static int write_phy_reg(struct fw_ohci *ohci, int addr, u32 val)
> =A0{
> - =A0 =A0 =A0 int i;
> + =A0 =A0 =A0 int i, ret;
>
> - =A0 =A0 =A0 reg_write(ohci, OHCI1394_PhyControl,
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 OHCI1394_PhyControl_Write(addr, val));
> + =A0 =A0 =A0 ret =3D reg_write_sclk_wait(ohci, OHCI1394_PhyControl,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 OHCI139=
4_PhyControl_Write(addr, val));
> + =A0 =A0 =A0 if (ret < 0)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 return ret;
> =A0 =A0 =A0 =A0for (i =3D 0; i < 3 + 100; i++) {
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 val =3D reg_read(ohci, OHCI1394_PhyControl);
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (!~val)
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 return -ENODEV; /* Card was=
 ejected. */
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 ret =3D reg_read_sclk_wait(ohci, OHCI1394_P=
hyControl, &val);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (ret < 0)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 return ret;
>
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0if (!(val & OHCI1394_PhyControl_WritePendi=
ng))
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0return 0;
> @@ -1207,13 +1287,22 @@ static struct descriptor *context_get_de
> =A0static void context_run(struct context *ctx, u32 extra)
> =A0{
> =A0 =A0 =A0 =A0struct fw_ohci *ohci =3D ctx->ohci;
> + =A0 =A0 =A0 int regs_base =3D ctx->regs;
>
> - =A0 =A0 =A0 reg_write(ohci, COMMAND_PTR(ctx->regs),
> + =A0 =A0 =A0 reg_write(ohci, COMMAND_PTR(regs_base),
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0le32_to_cpu(ctx->last->branch_address)=
);
> - =A0 =A0 =A0 reg_write(ohci, CONTROL_CLEAR(ctx->regs), ~0);
> - =A0 =A0 =A0 reg_write(ohci, CONTROL_SET(ctx->regs), CONTEXT_RUN | extra=
);
> +
> + =A0 =A0 =A0 if (regs_base < OHCI1394_IsoRcvContextBase(0)) {
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 reg_write(ohci, CONTROL_CLEAR(regs_base), ~=
0);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 reg_write(ohci, CONTROL_SET(regs_base), CON=
TEXT_RUN | extra);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 flush_writes(ohci);
> + =A0 =A0 =A0 } else {
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (reg_write_sclk(ohci, CONTROL_CLEAR(regs=
_base), ~0) =3D=3D 0)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 reg_write_sclk_flush(ohci, =
CONTROL_SET(regs_base),
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0=
 =A0 =A0 =A0 =A0CONTEXT_RUN | extra);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 /* FIXME handle regAccessFail? */
> + =A0 =A0 =A0 }
> =A0 =A0 =A0 =A0ctx->running =3D true;
> - =A0 =A0 =A0 flush_writes(ohci);
> =A0}
>
> =A0static void context_append(struct context *ctx,
> @@ -1234,17 +1323,30 @@ static void context_append(struct contex
> =A0static void context_stop(struct context *ctx)
> =A0{
> =A0 =A0 =A0 =A0struct fw_ohci *ohci =3D ctx->ohci;
> + =A0 =A0 =A0 int i, ret, regs_base =3D ctx->regs;
> =A0 =A0 =A0 =A0u32 reg;
> - =A0 =A0 =A0 int i;
>
> - =A0 =A0 =A0 reg_write(ohci, CONTROL_CLEAR(ctx->regs), CONTEXT_RUN);
> + =A0 =A0 =A0 if (regs_base < OHCI1394_IsoRcvContextBase(0))
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 reg_write(ohci, CONTROL_CLEAR(regs_base), C=
ONTEXT_RUN);
> + =A0 =A0 =A0 else
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 reg_write_sclk(ohci, CONTROL_CLEAR(regs_bas=
e), CONTEXT_RUN);
> =A0 =A0 =A0 =A0ctx->running =3D false;
>
> =A0 =A0 =A0 =A0for (i =3D 0; i < 1000; i++) {
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 reg =3D reg_read(ohci, CONTROL_SET(ctx->reg=
s));
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (regs_base < OHCI1394_IsoRcvContextBase(=
0)) {
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 reg =3D reg_read(ohci, CONT=
ROL_SET(regs_base));
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (!~reg)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 return;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 } else {
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 ret =3D reg_read_sclk(ohci,=
 CONTROL_SET(regs_base), &reg);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (ret =3D=3D -ENODEV)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 return;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (ret < 0)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 reg =3D ~0;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 }
> +
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0if ((reg & CONTEXT_ACTIVE) =3D=3D 0)
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0return;
> -
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0if (i)
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0udelay(10);
> =A0 =A0 =A0 =A0}
> @@ -1522,7 +1624,8 @@ static void handle_local_lock(struct fw_
> =A0 =A0 =A0 =A0struct fw_packet response;
> =A0 =A0 =A0 =A0int tcode, length, ext_tcode, sel, try;
> =A0 =A0 =A0 =A0__be32 *payload, lock_old;
> - =A0 =A0 =A0 u32 lock_arg, lock_data;
> + =A0 =A0 =A0 u32 lock_arg, lock_data, reg;
> + =A0 =A0 =A0 unsigned long flags;
>
> =A0 =A0 =A0 =A0tcode =3D HEADER_GET_TCODE(packet->header[0]);
> =A0 =A0 =A0 =A0length =3D HEADER_GET_DATA_LENGTH(packet->header[3]);
> @@ -1542,24 +1645,35 @@ static void handle_local_lock(struct fw_
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0goto out;
> =A0 =A0 =A0 =A0}
>
> + =A0 =A0 =A0 spin_lock_irqsave(&ohci->sclk_domain_reg_lock, flags);
> +
> =A0 =A0 =A0 =A0sel =3D (csr - CSR_BUS_MANAGER_ID) / 4;
> =A0 =A0 =A0 =A0reg_write(ohci, OHCI1394_CSRData, lock_data);
> =A0 =A0 =A0 =A0reg_write(ohci, OHCI1394_CSRCompareData, lock_arg);
> =A0 =A0 =A0 =A0reg_write(ohci, OHCI1394_CSRControl, sel);
>
> - =A0 =A0 =A0 for (try =3D 0; try < 20; try++)
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (reg_read(ohci, OHCI1394_CSRControl) & 0=
x80000000) {
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 lock_old =3D cpu_to_be32(re=
g_read(ohci,
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0=
 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 OHCI1394_CSRData));
> + =A0 =A0 =A0 for (try =3D 0; try < 20; try++) {
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 reg =3D reg_read(ohci, OHCI1394_CSRControl);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (check_reg_access_fail(ohci))
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 break;
> +
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (reg & OHCI1394_CSRControl_csrDone) {
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 lock_old =3D cpu_to_be32(re=
g_read(ohci, OHCI1394_CSRData));
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (check_reg_access_fail(o=
hci))
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 break;
> +
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0fw_fill_response(&response=
, packet->header,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 RCODE_COMPLETE,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 &lock_old, sizeof(lock_old));
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 goto out;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 goto out_unlock;
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0}
> + =A0 =A0 =A0 }
>
> =A0 =A0 =A0 =A0dev_err(ohci->card.device, "swap not done (CSR lock timeou=
t)\n");
> =A0 =A0 =A0 =A0fw_fill_response(&response, packet->header, RCODE_BUSY, NU=
LL, 0);
>
> + out_unlock:
> + =A0 =A0 =A0 spin_unlock_irqrestore(&ohci->sclk_domain_reg_lock, flags);
> =A0out:
> =A0 =A0 =A0 =A0fw_core_handle_response(&ohci->card, &response);
> =A0}
> @@ -1630,7 +1744,10 @@ static void detect_dead_context(struct f
> =A0{
> =A0 =A0 =A0 =A0u32 ctl;
>
> - =A0 =A0 =A0 ctl =3D reg_read(ohci, CONTROL_SET(regs));
> + =A0 =A0 =A0 if (regs < OHCI1394_IsoRcvContextBase(0))
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 ctl =3D reg_read(ohci, CONTROL_SET(regs));
> + =A0 =A0 =A0 else if (reg_read_sclk(ohci, CONTROL_SET(regs), &ctl) < 0)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 ctl =3D 0;
> =A0 =A0 =A0 =A0if (ctl & CONTEXT_DEAD)
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0dev_err(ohci->card.device,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0"DMA context %s has stoppe=
d, error code: %s\n",
> @@ -1687,7 +1804,7 @@ static u32 cycle_timer_ticks(u32 cycle_t
> =A0* error. =A0(A PCI read should take at least 20 ticks of the 24.576 MH=
z timer to
> =A0* execute, so we have enough precision to compute the ratio of the dif=
ferences.)
> =A0*/
> -static u32 get_cycle_time(struct fw_ohci *ohci)
> +static u32 __get_cycle_time(struct fw_ohci *ohci)
> =A0{
> =A0 =A0 =A0 =A0u32 c0, c1, c2;
> =A0 =A0 =A0 =A0u32 t0, t1, t2;
> @@ -1717,20 +1834,47 @@ static u32 get_cycle_time(struct fw_ohci
> =A0 =A0 =A0 =A0return c2;
> =A0}
>
> +static int get_cycle_time(struct fw_ohci *ohci, u32 *value)
> +{
> + =A0 =A0 =A0 unsigned long flags;
> + =A0 =A0 =A0 int i, ret;
> +
> + =A0 =A0 =A0 for (i =3D 0; i < 20; i++) {
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 spin_lock_irqsave(&ohci->sclk_domain_reg_lo=
ck, flags);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 *value =3D __get_cycle_time(ohci);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 ret =3D check_reg_access_fail(ohci);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 spin_unlock_irqrestore(&ohci->sclk_domain_r=
eg_lock, flags);
> +
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (ret !=3D -EAGAIN)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 return ret;
> + =A0 =A0 =A0 }
> + =A0 =A0 =A0 dev_err(ohci->card.device, "SClk is off, cannot read cycle =
timer\n");
> +
> + =A0 =A0 =A0 return ret;
> +}
> +
> =A0/*
> =A0* This function has to be called at least every 64 seconds. =A0The bus=
_time
> =A0* field stores not only the upper 25 bits of the BUS_TIME register but=
 also
> =A0* the most significant bit of the cycle timer in bit 6 so that we can =
detect
> =A0* changes in this bit.
> =A0*/
> -static u32 update_bus_time(struct fw_ohci *ohci)
> +static int update_bus_time(struct fw_ohci *ohci, u32 *value)
> =A0{
> - =A0 =A0 =A0 u32 cycle_time_seconds =3D get_cycle_time(ohci) >> 25;
> + =A0 =A0 =A0 u32 cycle_time, cycle_time_seconds;
> + =A0 =A0 =A0 int ret;
> +
> + =A0 =A0 =A0 ret =3D get_cycle_time(ohci, &cycle_time);
> + =A0 =A0 =A0 if (ret < 0)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 return ret;
>
> + =A0 =A0 =A0 cycle_time_seconds =3D cycle_time >> 25;
> =A0 =A0 =A0 =A0if ((ohci->bus_time & 0x40) !=3D (cycle_time_seconds & 0x4=
0))
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0ohci->bus_time +=3D 0x40;
> + =A0 =A0 =A0 if (value)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 *value =3D ohci->bus_time | cycle_time_seco=
nds;
>
> - =A0 =A0 =A0 return ohci->bus_time | cycle_time_seconds;
> + =A0 =A0 =A0 return 0;
> =A0}
>
> =A0static int get_status_for_port(struct fw_ohci *ohci, int port_index)
> @@ -1778,11 +1922,13 @@ static int get_self_id_pos(struct fw_ohc
> =A0*/
> =A0static int find_and_insert_self_id(struct fw_ohci *ohci, int self_id_c=
ount)
> =A0{
> - =A0 =A0 =A0 int reg, i, pos, status;
> + =A0 =A0 =A0 int ret, i, pos, status;
> =A0 =A0 =A0 =A0/* link active 1, speed 3, bridge 0, contender 1, more pac=
kets 0 */
> - =A0 =A0 =A0 u32 self_id =3D 0x8040c800;
> + =A0 =A0 =A0 u32 reg, self_id =3D 0x8040c800;
>
> - =A0 =A0 =A0 reg =3D reg_read(ohci, OHCI1394_NodeID);
> + =A0 =A0 =A0 ret =3D reg_read_sclk_wait(ohci, OHCI1394_NodeID, &reg);
> + =A0 =A0 =A0 if (ret < 0)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 return ret;
> =A0 =A0 =A0 =A0if (!(reg & OHCI1394_NodeID_idValid)) {
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0dev_notice(ohci->card.device,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 "node ID not valid, n=
ew bus reset in progress\n");
> @@ -1829,7 +1975,8 @@ static void bus_reset_work(struct work_s
> =A0 =A0 =A0 =A0dma_addr_t free_rom_bus =3D 0;
> =A0 =A0 =A0 =A0bool is_new_root;
>
> - =A0 =A0 =A0 reg =3D reg_read(ohci, OHCI1394_NodeID);
> + =A0 =A0 =A0 if (reg_read_sclk_wait(ohci, OHCI1394_NodeID, &reg) < 0)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 return;
> =A0 =A0 =A0 =A0if (!(reg & OHCI1394_NodeID_idValid)) {
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0dev_notice(ohci->card.device,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 "node ID not valid, n=
ew bus reset in progress\n");
> @@ -1844,8 +1991,8 @@ static void bus_reset_work(struct work_s
>
> =A0 =A0 =A0 =A0is_new_root =3D (reg & OHCI1394_NodeID_root) !=3D 0;
> =A0 =A0 =A0 =A0if (!(ohci->is_root && is_new_root))
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 reg_write(ohci, OHCI1394_LinkControlSet,
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 OHCI1394_LinkControl_cy=
cleMaster);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 reg_write_sclk_wait(ohci, OHCI1394_LinkCont=
rolSet,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 OHC=
I1394_LinkControl_cycleMaster);
> =A0 =A0 =A0 =A0ohci->is_root =3D is_new_root;
>
> =A0 =A0 =A0 =A0reg =3D reg_read(ohci, OHCI1394_SelfIDCount);
> @@ -1987,8 +2134,8 @@ static void bus_reset_work(struct work_s
> =A0 =A0 =A0 =A0}
>
> =A0#ifdef CONFIG_FIREWIRE_OHCI_REMOTE_DMA
> - =A0 =A0 =A0 reg_write(ohci, OHCI1394_PhyReqFilterHiSet, ~0);
> - =A0 =A0 =A0 reg_write(ohci, OHCI1394_PhyReqFilterLoSet, ~0);
> + =A0 =A0 =A0 reg_write_sclk(ohci, OHCI1394_PhyReqFilterHiSet, ~0);
> + =A0 =A0 =A0 reg_write_sclk(ohci, OHCI1394_PhyReqFilterLoSet, ~0);
> =A0#endif
>
> =A0 =A0 =A0 =A0spin_unlock_irqrestore(&ohci->lock, flags);
> @@ -2063,9 +2210,6 @@ static irqreturn_t irq_handler(int irq,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0}
> =A0 =A0 =A0 =A0}
>
> - =A0 =A0 =A0 if (unlikely(event & OHCI1394_regAccessFail))
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 dev_err(ohci->card.device, "register access=
 failure\n");
> -
> =A0 =A0 =A0 =A0if (unlikely(event & OHCI1394_postedWriteErr)) {
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0reg_read(ohci, OHCI1394_PostedWriteAddress=
Hi);
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0reg_read(ohci, OHCI1394_PostedWriteAddress=
Lo);
> @@ -2079,8 +2223,8 @@ static irqreturn_t irq_handler(int irq,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0if (printk_ratelimit())
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0dev_notice(ohci->card.devi=
ce,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 "isoc=
hronous cycle too long\n");
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 reg_write(ohci, OHCI1394_LinkControlSet,
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 OHCI1394_LinkControl_cy=
cleMaster);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 reg_write_sclk(ohci, OHCI1394_LinkControlSe=
t,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0OHCI1394_Lin=
kControl_cycleMaster);
> =A0 =A0 =A0 =A0}
>
> =A0 =A0 =A0 =A0if (unlikely(event & OHCI1394_cycleInconsistent)) {
> @@ -2100,7 +2244,7 @@ static irqreturn_t irq_handler(int irq,
>
> =A0 =A0 =A0 =A0if (event & OHCI1394_cycle64Seconds) {
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0spin_lock(&ohci->lock);
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 update_bus_time(ohci);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 update_bus_time(ohci, NULL);
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0spin_unlock(&ohci->lock);
> =A0 =A0 =A0 =A0} else
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0flush_writes(ohci);
> @@ -2215,7 +2359,7 @@ static int ohci_enable(struct fw_card *c
> =A0{
> =A0 =A0 =A0 =A0struct fw_ohci *ohci =3D fw_ohci(card);
> =A0 =A0 =A0 =A0struct pci_dev *dev =3D to_pci_dev(card->device);
> - =A0 =A0 =A0 u32 lps, seconds, version, irqs;
> + =A0 =A0 =A0 u32 lps, seconds, version, irqs, reg;
> =A0 =A0 =A0 =A0int i, ret;
>
> =A0 =A0 =A0 =A0if (software_reset(ohci)) {
> @@ -2246,6 +2390,7 @@ static int ohci_enable(struct fw_card *c
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0dev_err(card->device, "failed to set Link =
Power Status\n");
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0return -EIO;
> =A0 =A0 =A0 =A0}
> + =A0 =A0 =A0 reg_write(ohci, OHCI1394_IntEventClear, OHCI1394_regAccessF=
ail);
>
> =A0 =A0 =A0 =A0if (ohci->quirks & QUIRK_TI_SLLZ059) {
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0ret =3D probe_tsb41ba3d(ohci);
> @@ -2261,9 +2406,11 @@ static int ohci_enable(struct fw_card *c
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0OHCI1394_HCControl_noByteSwapData);
>
> =A0 =A0 =A0 =A0reg_write(ohci, OHCI1394_SelfIDBuffer, ohci->self_id_bus);
> - =A0 =A0 =A0 reg_write(ohci, OHCI1394_LinkControlSet,
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 OHCI1394_LinkControl_cycleTimerEnable |
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 OHCI1394_LinkControl_cycleMaster);
> + =A0 =A0 =A0 ret =3D reg_write_sclk_wait(ohci, OHCI1394_LinkControlSet,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 OHCI139=
4_LinkControl_cycleTimerEnable |
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 OHCI139=
4_LinkControl_cycleMaster);
> + =A0 =A0 =A0 if (ret < 0)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 return ret;
>
> =A0 =A0 =A0 =A0reg_write(ohci, OHCI1394_ATRetries,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0OHCI1394_MAX_AT_REQ_RETRIES |
> @@ -2272,8 +2419,11 @@ static int ohci_enable(struct fw_card *c
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0(200 << 16));
>
> =A0 =A0 =A0 =A0seconds =3D lower_32_bits(get_seconds());
> - =A0 =A0 =A0 reg_write(ohci, OHCI1394_IsochronousCycleTimer, seconds << =
25);
> =A0 =A0 =A0 =A0ohci->bus_time =3D seconds & ~0x3f;
> + =A0 =A0 =A0 ret =3D reg_write_sclk_wait(ohci, OHCI1394_IsochronousCycle=
Timer,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 seconds=
 << 25);
> + =A0 =A0 =A0 if (ret < 0)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 return ret;
>
> =A0 =A0 =A0 =A0version =3D reg_read(ohci, OHCI1394_Version) & 0x00ff00ff;
> =A0 =A0 =A0 =A0if (version >=3D OHCI_VERSION_1_1) {
> @@ -2283,9 +2433,16 @@ static int ohci_enable(struct fw_card *c
> =A0 =A0 =A0 =A0}
>
> =A0 =A0 =A0 =A0/* Get implemented bits of the priority arbitration reques=
t counter. */
> - =A0 =A0 =A0 reg_write(ohci, OHCI1394_FairnessControl, 0x3f);
> - =A0 =A0 =A0 ohci->pri_req_max =3D reg_read(ohci, OHCI1394_FairnessContr=
ol) & 0x3f;
> - =A0 =A0 =A0 reg_write(ohci, OHCI1394_FairnessControl, 0);
> + =A0 =A0 =A0 ret =3D reg_write_sclk_wait(ohci, OHCI1394_FairnessControl,=
 0x3f);
> + =A0 =A0 =A0 if (ret < 0)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 return ret;
> + =A0 =A0 =A0 ret =3D reg_read_sclk_wait(ohci, OHCI1394_FairnessControl, =
&reg);
> + =A0 =A0 =A0 if (ret < 0)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 return ret;
> + =A0 =A0 =A0 ret =3D reg_write_sclk_wait(ohci, OHCI1394_FairnessControl,=
 0);
> + =A0 =A0 =A0 if (ret < 0)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 return ret;
> + =A0 =A0 =A0 ohci->pri_req_max =3D reg & 0x3f;
> =A0 =A0 =A0 =A0card->priority_budget_implemented =3D ohci->pri_req_max !=
=3D 0;
>
> =A0 =A0 =A0 =A0reg_write(ohci, OHCI1394_PhyUpperBound, 0x00010000);
> @@ -2345,24 +2502,20 @@ static int ohci_enable(struct fw_card *c
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0be32_to_cpu(ohci->next_config_rom[2]));
> =A0 =A0 =A0 =A0reg_write(ohci, OHCI1394_ConfigROMmap, ohci->next_config_r=
om_bus);
>
> - =A0 =A0 =A0 reg_write(ohci, OHCI1394_AsReqFilterHiSet, 0x80000000);
> + =A0 =A0 =A0 ret =3D reg_write_sclk_wait(ohci, OHCI1394_AsReqFilterHiSet=
, 0x80000000);
> + =A0 =A0 =A0 if (ret < 0)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 goto out;
>
> =A0 =A0 =A0 =A0if (!(ohci->quirks & QUIRK_NO_MSI))
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0pci_enable_msi(dev);
> - =A0 =A0 =A0 if (request_irq(dev->irq, irq_handler,
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 pci_dev_msi_enabled(dev) ? =
0 : IRQF_SHARED,
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 ohci_driver_name, ohci)) {
> + =A0 =A0 =A0 ret =3D request_irq(dev->irq, irq_handler,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 pci_dev_msi_enabled(dev=
) ? 0 : IRQF_SHARED,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 ohci_driver_name, ohci);
> + =A0 =A0 =A0 if (ret < 0) {
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0dev_err(card->device, "failed to allocate =
interrupt %d\n",
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0dev->irq);
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0pci_disable_msi(dev);
> -
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (config_rom) {
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 dma_free_coherent(ohci->car=
d.device, CONFIG_ROM_SIZE,
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0=
 =A0 =A0 ohci->next_config_rom,
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0=
 =A0 =A0 ohci->next_config_rom_bus);
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 ohci->next_config_rom =3D N=
ULL;
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 }
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 return -EIO;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 goto out;
> =A0 =A0 =A0 =A0}
>
> =A0 =A0 =A0 =A0irqs =3D =A0OHCI1394_reqTxComplete | OHCI1394_respTxComple=
te |
> @@ -2370,7 +2523,6 @@ static int ohci_enable(struct fw_card *c
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0OHCI1394_isochTx | OHCI1394_isochRx |
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0OHCI1394_postedWriteErr |
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0OHCI1394_selfIDComplete |
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 OHCI1394_regAccessFail |
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0OHCI1394_cycle64Seconds |
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0OHCI1394_cycleInconsistent |
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0OHCI1394_unrecoverableError |
> @@ -2384,9 +2536,11 @@ static int ohci_enable(struct fw_card *c
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0OHCI1394_HCControl_linkEnable |
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0OHCI1394_HCControl_BIBimageValid);
>
> - =A0 =A0 =A0 reg_write(ohci, OHCI1394_LinkControlSet,
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 OHCI1394_LinkControl_rcvSelfID |
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 OHCI1394_LinkControl_rcvPhyPkt);
> + =A0 =A0 =A0 ret =3D reg_write_sclk_wait(ohci, OHCI1394_LinkControlSet,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 OHCI139=
4_LinkControl_rcvSelfID |
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 OHCI139=
4_LinkControl_rcvPhyPkt);
> + =A0 =A0 =A0 if (ret < 0)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 goto out;
>
> =A0 =A0 =A0 =A0ar_context_run(&ohci->ar_request_ctx);
> =A0 =A0 =A0 =A0ar_context_run(&ohci->ar_response_ctx);
> @@ -2397,6 +2551,14 @@ static int ohci_enable(struct fw_card *c
> =A0 =A0 =A0 =A0fw_schedule_bus_reset(&ohci->card, false, true);
>
> =A0 =A0 =A0 =A0return 0;
> + out:
> + =A0 =A0 =A0 if (config_rom) {
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 dma_free_coherent(ohci->card.device, CONFIG=
_ROM_SIZE,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 ohci->n=
ext_config_rom,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 ohci->n=
ext_config_rom_bus);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 ohci->next_config_rom =3D NULL;
> + =A0 =A0 =A0 }
> + =A0 =A0 =A0 return ret;
> =A0}
>
> =A0static int ohci_set_config_rom(struct fw_card *card,
> @@ -2537,7 +2699,7 @@ static int ohci_enable_phys_dma(struct f
> =A0#else
> =A0 =A0 =A0 =A0struct fw_ohci *ohci =3D fw_ohci(card);
> =A0 =A0 =A0 =A0unsigned long flags;
> - =A0 =A0 =A0 int n, ret =3D 0;
> + =A0 =A0 =A0 int n, ret;
>
> =A0 =A0 =A0 =A0/*
> =A0 =A0 =A0 =A0 * FIXME: =A0Make sure this bitmask is cleared when we cle=
ar the busReset
> @@ -2558,11 +2720,11 @@ static int ohci_enable_phys_dma(struct f
>
> =A0 =A0 =A0 =A0n =3D (node_id & 0xffc0) =3D=3D LOCAL_BUS ? node_id & 0x3f=
 : 63;
> =A0 =A0 =A0 =A0if (n < 32)
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 reg_write(ohci, OHCI1394_PhyReqFilterLoSet,=
 1 << n);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 ret =3D reg_write_sclk_flush(ohci, OHCI1394=
_PhyReqFilterLoSet,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0=
 =A0 =A0 =A01 << n);
> =A0 =A0 =A0 =A0else
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 reg_write(ohci, OHCI1394_PhyReqFilterHiSet,=
 1 << (n - 32));
> -
> - =A0 =A0 =A0 flush_writes(ohci);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 ret =3D reg_write_sclk_flush(ohci, OHCI1394=
_PhyReqFilterHiSet,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0=
 =A0 =A0 =A01 << (n - 32));
> =A0out:
> =A0 =A0 =A0 =A0spin_unlock_irqrestore(&ohci->lock, flags);
>
> @@ -2570,31 +2732,37 @@ static int ohci_enable_phys_dma(struct f
> =A0#endif /* CONFIG_FIREWIRE_OHCI_REMOTE_DMA */
> =A0}
>
> -static u32 ohci_read_csr(struct fw_card *card, int csr_offset)
> +static int ohci_read_csr(struct fw_card *card, int csr_offset, u32 *valu=
e)
> =A0{
> =A0 =A0 =A0 =A0struct fw_ohci *ohci =3D fw_ohci(card);
> =A0 =A0 =A0 =A0unsigned long flags;
> - =A0 =A0 =A0 u32 value;
> + =A0 =A0 =A0 u32 tmp;
> + =A0 =A0 =A0 int ret;
>
> =A0 =A0 =A0 =A0switch (csr_offset) {
> =A0 =A0 =A0 =A0case CSR_STATE_CLEAR:
> =A0 =A0 =A0 =A0case CSR_STATE_SET:
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (ohci->is_root &&
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 (reg_read(ohci, OHCI1394_LinkContro=
lSet) &
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0OHCI1394_LinkControl_cycleMaster=
))
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 value =3D CSR_STATE_BIT_CMS=
TR;
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 else
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 value =3D 0;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (ohci->is_root) {
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 ret =3D reg_read_sclk(ohci,=
 OHCI1394_LinkControlSet, &tmp);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 *value =3D tmp & OHCI1394_L=
inkControl_cycleMaster ?
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0CSR_STAT=
E_BIT_CMSTR : 0;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 } else {
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 ret =3D 0;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 *value =3D 0;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 }
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0if (ohci->csr_state_setclear_abdicate)
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 value |=3D CSR_STATE_BIT_AB=
DICATE;
> -
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 return value;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 *value |=3D CSR_STATE_BIT_A=
BDICATE;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 break;
>
> =A0 =A0 =A0 =A0case CSR_NODE_IDS:
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 return reg_read(ohci, OHCI1394_NodeID) << 1=
6;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 ret =3D reg_read_sclk(ohci, OHCI1394_NodeID=
, &tmp);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 *value =3D tmp << 16;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 ret =3D 0;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 break;
>
> =A0 =A0 =A0 =A0case CSR_CYCLE_TIME:
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 return get_cycle_time(ohci);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 ret =3D get_cycle_time(ohci, value);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 break;
>
> =A0 =A0 =A0 =A0case CSR_BUS_TIME:
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0/*
> @@ -2603,66 +2771,75 @@ static u32 ohci_read_csr(struct fw_card
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 * better check here, too, if the bus time=
 needs to be updated.
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 */
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0spin_lock_irqsave(&ohci->lock, flags);
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 value =3D update_bus_time(ohci);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 ret =3D update_bus_time(ohci, value);
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0spin_unlock_irqrestore(&ohci->lock, flags);
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 return value;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 break;
>
> =A0 =A0 =A0 =A0case CSR_BUSY_TIMEOUT:
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 value =3D reg_read(ohci, OHCI1394_ATRetries=
);
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 return (value >> 4) & 0x0ffff00f;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 *value =3D (reg_read(ohci, OHCI1394_ATRetri=
es) >> 4) & 0x0ffff00f;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 ret =3D 0;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 break;
>
> =A0 =A0 =A0 =A0case CSR_PRIORITY_BUDGET:
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 return (reg_read(ohci, OHCI1394_FairnessCon=
trol) & 0x3f) |
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 (ohci->pri_req_max << 8);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 ret =3D reg_read_sclk(ohci, OHCI1394_Fairne=
ssControl, &tmp);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 *value =3D (tmp & 0x3f) | (ohci->pri_req_ma=
x << 8);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 break;
>
> =A0 =A0 =A0 =A0default:
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0WARN_ON(1);
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 return 0;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 ret =3D -EINVAL;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 break;
> =A0 =A0 =A0 =A0}
> +
> + =A0 =A0 =A0 return ret;
> =A0}
>
> -static void ohci_write_csr(struct fw_card *card, int csr_offset, u32 val=
ue)
> +static int ohci_write_csr(struct fw_card *card, int csr_offset, u32 valu=
e)
> =A0{
> =A0 =A0 =A0 =A0struct fw_ohci *ohci =3D fw_ohci(card);
> =A0 =A0 =A0 =A0unsigned long flags;
> + =A0 =A0 =A0 int ret;
>
> =A0 =A0 =A0 =A0switch (csr_offset) {
> =A0 =A0 =A0 =A0case CSR_STATE_CLEAR:
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 if ((value & CSR_STATE_BIT_CMSTR) && ohci->=
is_root) {
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 reg_write(ohci, OHCI1394_Li=
nkControlClear,
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 OHCI139=
4_LinkControl_cycleMaster);
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 flush_writes(ohci);
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 }
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (value & CSR_STATE_BIT_ABDICATE)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 if ((value & CSR_STATE_BIT_CMSTR) && ohci->=
is_root)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 ret =3D reg_write_sclk_flus=
h(ohci,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0=
 =A0 OHCI1394_LinkControlClear,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0=
 =A0 OHCI1394_LinkControl_cycleMaster);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 else
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 ret =3D 0;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (value & CSR_STATE_BIT_ABDICATE && ret =
=3D=3D 0)
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0ohci->csr_state_setclear_a=
bdicate =3D false;
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0break;
>
> =A0 =A0 =A0 =A0case CSR_STATE_SET:
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 if ((value & CSR_STATE_BIT_CMSTR) && ohci->=
is_root) {
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 reg_write(ohci, OHCI1394_Li=
nkControlSet,
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 OHCI139=
4_LinkControl_cycleMaster);
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 flush_writes(ohci);
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 }
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (value & CSR_STATE_BIT_ABDICATE)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 if ((value & CSR_STATE_BIT_CMSTR) && ohci->=
is_root)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 ret =3D reg_write_sclk_flus=
h(ohci,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0=
 =A0 OHCI1394_LinkControlSet,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0=
 =A0 OHCI1394_LinkControl_cycleMaster);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 else
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 ret =3D 0;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (value & CSR_STATE_BIT_ABDICATE && ret =
=3D=3D 0)
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0ohci->csr_state_setclear_a=
bdicate =3D true;
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0break;
>
> =A0 =A0 =A0 =A0case CSR_NODE_IDS:
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 reg_write(ohci, OHCI1394_NodeID, value >> 1=
6);
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 flush_writes(ohci);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 ret =3D reg_write_sclk_flush(ohci, OHCI1394=
_NodeID, value >> 16);
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0break;
>
> =A0 =A0 =A0 =A0case CSR_CYCLE_TIME:
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 reg_write(ohci, OHCI1394_IsochronousCycleTi=
mer, value);
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 reg_write(ohci, OHCI1394_IntEventSet,
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 OHCI1394_cycleInconsist=
ent);
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 flush_writes(ohci);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 ret =3D reg_write_sclk_flush(ohci,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 OHCI1394_Is=
ochronousCycleTimer, value);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (ret =3D=3D 0)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 reg_write(ohci, OHCI1394_In=
tEventSet,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 OHCI139=
4_cycleInconsistent);
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0break;
>
> =A0 =A0 =A0 =A0case CSR_BUS_TIME:
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0spin_lock_irqsave(&ohci->lock, flags);
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0ohci->bus_time =3D (ohci->bus_time & 0x7f)=
 | (value & ~0x7f);
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0spin_unlock_irqrestore(&ohci->lock, flags);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 ret =3D 0;
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0break;
>
> =A0 =A0 =A0 =A0case CSR_BUSY_TIMEOUT:
> @@ -2670,17 +2847,21 @@ static void ohci_write_csr(struct fw_car
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0((value & 0xf) << 8) | ((v=
alue & 0x0ffff000) << 4);
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0reg_write(ohci, OHCI1394_ATRetries, value);
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0flush_writes(ohci);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 ret =3D 0;
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0break;
>
> =A0 =A0 =A0 =A0case CSR_PRIORITY_BUDGET:
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 reg_write(ohci, OHCI1394_FairnessControl, v=
alue & 0x3f);
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 flush_writes(ohci);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 ret =3D reg_write_sclk_flush(ohci, OHCI1394=
_FairnessControl,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0=
 =A0 =A0 =A0value & 0x3f);
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0break;
>
> =A0 =A0 =A0 =A0default:
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0WARN_ON(1);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 ret =3D -EINVAL;
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0break;
> =A0 =A0 =A0 =A0}
> +
> + =A0 =A0 =A0 return ret;
> =A0}
>
> =A0static void flush_iso_completions(struct iso_context *ctx)
> @@ -2872,16 +3053,23 @@ static int handle_it_packet(struct conte
> =A0 =A0 =A0 =A0return 1;
> =A0}
>
> -static void set_multichannel_mask(struct fw_ohci *ohci, u64 channels)
> +static int set_multichannel_mask(struct fw_ohci *ohci, u64 channels)
> =A0{
> =A0 =A0 =A0 =A0u32 hi =3D channels >> 32, lo =3D channels;
> + =A0 =A0 =A0 unsigned long flags;
> + =A0 =A0 =A0 int ret;
>
> + =A0 =A0 =A0 spin_lock_irqsave(&ohci->sclk_domain_reg_lock, flags);
> =A0 =A0 =A0 =A0reg_write(ohci, OHCI1394_IRMultiChanMaskHiClear, ~hi);
> =A0 =A0 =A0 =A0reg_write(ohci, OHCI1394_IRMultiChanMaskLoClear, ~lo);
> =A0 =A0 =A0 =A0reg_write(ohci, OHCI1394_IRMultiChanMaskHiSet, hi);
> =A0 =A0 =A0 =A0reg_write(ohci, OHCI1394_IRMultiChanMaskLoSet, lo);
> - =A0 =A0 =A0 mmiowb();
> - =A0 =A0 =A0 ohci->mc_channels =3D channels;
> + =A0 =A0 =A0 ret =3D check_reg_access_fail(ohci);
> + =A0 =A0 =A0 if (ret =3D=3D 0)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 ohci->mc_channels =3D channels;
> + =A0 =A0 =A0 spin_unlock_irqrestore(&ohci->sclk_domain_reg_lock, flags);
> +
> + =A0 =A0 =A0 return ret;
> =A0}
>
> =A0static struct fw_iso_context *ohci_allocate_iso_context(struct fw_card=
 *card,
> @@ -2956,12 +3144,16 @@ static struct fw_iso_context *ohci_alloc
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0goto out_with_header;
>
> =A0 =A0 =A0 =A0if (type =3D=3D FW_ISO_CONTEXT_RECEIVE_MULTICHANNEL) {
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 set_multichannel_mask(ohci, 0);
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0ctx->mc_completed =3D 0;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 ret =3D set_multichannel_mask(ohci, 0);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (ret < 0)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 goto out_with_context;
> =A0 =A0 =A0 =A0}
>
> =A0 =A0 =A0 =A0return &ctx->base;
>
> + out_with_context:
> + =A0 =A0 =A0 context_release(&ctx->context);
> =A0out_with_header:
> =A0 =A0 =A0 =A0free_page((unsigned long)ctx->header);
> =A0out:
> @@ -3412,12 +3604,20 @@ static int ohci_queue_iso(struct fw_iso_
> =A0 =A0 =A0 =A0return ret;
> =A0}
>
> -static void ohci_flush_queue_iso(struct fw_iso_context *base)
> +static int ohci_flush_queue_iso(struct fw_iso_context *base)
> =A0{
> =A0 =A0 =A0 =A0struct context *ctx =3D
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0&container_of(base, struct=
 iso_context, base)->context;
> + =A0 =A0 =A0 int ret, regs_base =3D ctx->regs;
>
> - =A0 =A0 =A0 reg_write(ctx->ohci, CONTROL_SET(ctx->regs), CONTEXT_WAKE);
> + =A0 =A0 =A0 if (regs_base < OHCI1394_IsoRcvContextBase(0)) {
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 ret =3D 0;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 reg_write(ctx->ohci, CONTROL_SET(regs_base)=
, CONTEXT_WAKE);
> + =A0 =A0 =A0 } else {
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 ret =3D reg_write_sclk(ctx->ohci, CONTROL_S=
ET(regs_base),
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0=
CONTEXT_WAKE);
> + =A0 =A0 =A0 }
> + =A0 =A0 =A0 return ret;
> =A0}
>
> =A0static int ohci_flush_iso_completions(struct fw_iso_context *base)
> @@ -3539,6 +3739,7 @@ static int __devinit pci_probe(struct pc
> =A0 =A0 =A0 =A0pci_set_drvdata(dev, ohci);
>
> =A0 =A0 =A0 =A0spin_lock_init(&ohci->lock);
> + =A0 =A0 =A0 spin_lock_init(&ohci->sclk_domain_reg_lock);
> =A0 =A0 =A0 =A0mutex_init(&ohci->phy_reg_mutex);
>
> =A0 =A0 =A0 =A0INIT_WORK(&ohci->bus_reset_work, bus_reset_work);
> --- a/drivers/firewire/ohci.h
> +++ b/drivers/firewire/ohci.h
> @@ -6,9 +6,10 @@
> =A0#define OHCI1394_Version =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A00x=
000
> =A0#define OHCI1394_GUID_ROM =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 0x004
> =A0#define OHCI1394_ATRetries =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A00x008
> -#define OHCI1394_CSRData =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A00x00C
> -#define OHCI1394_CSRCompareData =A0 =A0 =A0 =A0 =A0 =A0 =A0 0x010
> -#define OHCI1394_CSRControl =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 0x014
> +#define OHCI1394_CSRData =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A00x00=
C =A0 =A0/* SCLK domain */
> +#define OHCI1394_CSRCompareData =A0 =A0 =A0 =A0 =A0 =A0 =A0 0x010 =A0 =
=A0/* SCLK domain */
> +#define OHCI1394_CSRControl =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 0x014 =
=A0 =A0/* SCLK domain */
> +#define =A0OHCI1394_CSRControl_csrDone =A0 =A0 =A0 =A0 =A0 0x80000000
> =A0#define OHCI1394_ConfigROMhdr =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 0x018
> =A0#define OHCI1394_BusID =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0=
0x01C
> =A0#define OHCI1394_BusOptions =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 0x020
> @@ -31,10 +32,10 @@
> =A0#define OHCI1394_SelfIDBuffer =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 0x064
> =A0#define OHCI1394_SelfIDCount =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A00x068
> =A0#define =A0OHCI1394_SelfIDCount_selfIDError =A0 =A0 =A00x80000000
> -#define OHCI1394_IRMultiChanMaskHiSet =A0 =A0 =A0 =A0 0x070
> -#define OHCI1394_IRMultiChanMaskHiClear =A0 =A0 =A0 0x074
> -#define OHCI1394_IRMultiChanMaskLoSet =A0 =A0 =A0 =A0 0x078
> -#define OHCI1394_IRMultiChanMaskLoClear =A0 =A0 =A0 0x07C
> +#define OHCI1394_IRMultiChanMaskHiSet =A0 =A0 =A0 =A0 0x070 =A0 =A0/* SC=
LK domain */
> +#define OHCI1394_IRMultiChanMaskHiClear =A0 =A0 =A0 0x074 =A0 =A0/* SCLK=
 domain */
> +#define OHCI1394_IRMultiChanMaskLoSet =A0 =A0 =A0 =A0 0x078 =A0 =A0/* SC=
LK domain */
> +#define OHCI1394_IRMultiChanMaskLoClear =A0 =A0 =A0 0x07C =A0 =A0/* SCLK=
 domain */
> =A0#define OHCI1394_IntEventSet =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A00x080
> =A0#define OHCI1394_IntEventClear =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A00x084
> =A0#define OHCI1394_IntMaskSet =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 0x088
> @@ -50,34 +51,34 @@
> =A0#define OHCI1394_InitialBandwidthAvailable =A0 =A00x0B0
> =A0#define OHCI1394_InitialChannelsAvailableHi =A0 0x0B4
> =A0#define OHCI1394_InitialChannelsAvailableLo =A0 0x0B8
> -#define OHCI1394_FairnessControl =A0 =A0 =A0 =A0 =A0 =A0 =A00x0DC
> -#define OHCI1394_LinkControlSet =A0 =A0 =A0 =A0 =A0 =A0 =A0 0x0E0
> -#define OHCI1394_LinkControlClear =A0 =A0 =A0 =A0 =A0 =A0 0x0E4
> +#define OHCI1394_FairnessControl =A0 =A0 =A0 =A0 =A0 =A0 =A00x0DC =A0 =
=A0/* SCLK domain */
> +#define OHCI1394_LinkControlSet =A0 =A0 =A0 =A0 =A0 =A0 =A0 0x0E0 =A0 =
=A0/* SCLK domain */
> +#define OHCI1394_LinkControlClear =A0 =A0 =A0 =A0 =A0 =A0 0x0E4 =A0 =A0/=
* SCLK domain */
> =A0#define =A0 OHCI1394_LinkControl_rcvSelfID =A0 =A0 =A0 (1 << 9)
> =A0#define =A0 OHCI1394_LinkControl_rcvPhyPkt =A0 =A0 =A0 (1 << 10)
> =A0#define =A0 OHCI1394_LinkControl_cycleTimerEnable =A0 =A0 =A0 =A0(1 <<=
 20)
> =A0#define =A0 OHCI1394_LinkControl_cycleMaster =A0 =A0 (1 << 21)
> =A0#define =A0 OHCI1394_LinkControl_cycleSource =A0 =A0 (1 << 22)
> -#define OHCI1394_NodeID =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 0x0E8
> +#define OHCI1394_NodeID =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 0x0E=
8 =A0 =A0/* SCLK domain */
> =A0#define =A0 OHCI1394_NodeID_idValid =A0 =A0 =A0 =A0 =A0 =A0 0x80000000
> =A0#define =A0 OHCI1394_NodeID_root =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A00x4000=
0000
> =A0#define =A0 OHCI1394_NodeID_nodeNumber =A0 =A0 =A0 =A0 =A00x0000003f
> =A0#define =A0 OHCI1394_NodeID_busNumber =A0 =A0 =A0 =A0 =A0 0x0000ffc0
> -#define OHCI1394_PhyControl =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 0x0EC
> +#define OHCI1394_PhyControl =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 0x0EC =
=A0 =A0/* SCLK domain */
> =A0#define =A0 OHCI1394_PhyControl_Read(addr) =A0 =A0 =A0 (((addr) << 8) =
| 0x00008000)
> =A0#define =A0 OHCI1394_PhyControl_ReadDone =A0 =A0 =A0 =A0 0x80000000
> =A0#define =A0 OHCI1394_PhyControl_ReadData(r) =A0 =A0 =A0(((r) & 0x00ff0=
000) >> 16)
> =A0#define =A0 OHCI1394_PhyControl_Write(addr, data) =A0 =A0 =A0 =A0(((ad=
dr) << 8) | (data) | 0x00004000)
> =A0#define =A0 OHCI1394_PhyControl_WritePending =A0 =A0 0x00004000
> -#define OHCI1394_IsochronousCycleTimer =A0 =A0 =A0 =A00x0F0
> -#define OHCI1394_AsReqFilterHiSet =A0 =A0 =A0 =A0 =A0 =A0 0x100
> -#define OHCI1394_AsReqFilterHiClear =A0 =A0 =A0 =A0 =A0 0x104
> -#define OHCI1394_AsReqFilterLoSet =A0 =A0 =A0 =A0 =A0 =A0 0x108
> -#define OHCI1394_AsReqFilterLoClear =A0 =A0 =A0 =A0 =A0 0x10C
> -#define OHCI1394_PhyReqFilterHiSet =A0 =A0 =A0 =A0 =A0 =A00x110
> -#define OHCI1394_PhyReqFilterHiClear =A0 =A0 =A0 =A0 =A00x114
> -#define OHCI1394_PhyReqFilterLoSet =A0 =A0 =A0 =A0 =A0 =A00x118
> -#define OHCI1394_PhyReqFilterLoClear =A0 =A0 =A0 =A0 =A00x11C
> +#define OHCI1394_IsochronousCycleTimer =A0 =A0 =A0 =A00x0F0 =A0 =A0/* SC=
LK domain */
> +#define OHCI1394_AsReqFilterHiSet =A0 =A0 =A0 =A0 =A0 =A0 0x100 =A0 =A0/=
* SCLK domain */
> +#define OHCI1394_AsReqFilterHiClear =A0 =A0 =A0 =A0 =A0 0x104 =A0 =A0/* =
SCLK domain */
> +#define OHCI1394_AsReqFilterLoSet =A0 =A0 =A0 =A0 =A0 =A0 0x108 =A0 =A0/=
* SCLK domain */
> +#define OHCI1394_AsReqFilterLoClear =A0 =A0 =A0 =A0 =A0 0x10C =A0 =A0/* =
SCLK domain */
> +#define OHCI1394_PhyReqFilterHiSet =A0 =A0 =A0 =A0 =A0 =A00x110 =A0 =A0/=
* SCLK domain */
> +#define OHCI1394_PhyReqFilterHiClear =A0 =A0 =A0 =A0 =A00x114 =A0 =A0/* =
SCLK domain */
> +#define OHCI1394_PhyReqFilterLoSet =A0 =A0 =A0 =A0 =A0 =A00x118 =A0 =A0/=
* SCLK domain */
> +#define OHCI1394_PhyReqFilterLoClear =A0 =A0 =A0 =A0 =A00x11C =A0 =A0/* =
SCLK domain */
> =A0#define OHCI1394_PhyUpperBound =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A00x120
>
> =A0#define OHCI1394_AsReqTrContextBase =A0 =A0 =A0 =A0 =A0 0x180
> @@ -108,8 +109,8 @@
>
> =A0/* Isochronous receive registers */
> =A0#define OHCI1394_IsoRcvContextBase(n) =A0 =A0 =A0 =A0 (0x400 + 32 * (n=
))
> -#define OHCI1394_IsoRcvContextControlSet(n) =A0 (0x400 + 32 * (n))
> -#define OHCI1394_IsoRcvContextControlClear(n) (0x404 + 32 * (n))
> +#define OHCI1394_IsoRcvContextControlSet(n) =A0 (0x400 + 32 * (n)) /* SC=
LK domain */
> +#define OHCI1394_IsoRcvContextControlClear(n) (0x404 + 32 * (n)) /* SCLK=
 domain */
> =A0#define OHCI1394_IsoRcvCommandPtr(n) =A0 =A0 =A0 =A0 =A0(0x40C + 32 * =
(n))
> =A0#define OHCI1394_IsoRcvContextMatch(n) =A0 =A0 =A0 =A0(0x410 + 32 * (n=
))
>
> --- a/include/linux/firewire.h
> +++ b/include/linux/firewire.h
> @@ -425,7 +425,7 @@ int fw_iso_context_queue(struct fw_iso_c
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 struct fw_iso_packet *pac=
ket,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 struct fw_iso_buffer *buf=
fer,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 unsigned long payload);
> -void fw_iso_context_queue_flush(struct fw_iso_context *ctx);
> +int fw_iso_context_queue_flush(struct fw_iso_context *ctx);
> =A0int fw_iso_context_flush_completions(struct fw_iso_context *ctx);
> =A0int fw_iso_context_start(struct fw_iso_context *ctx,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 int cycle, int sync, int =
tags);
>
>
> --
> Stefan Richter
> -=3D=3D=3D=3D=3D-=3D=3D=3D-- -=3D-- ----=3D
> http://arcgraph.de/sr/

Thanks,
--
Ming Lei



