Message-ID: <51E5AB59.1030107@ladisch.de>
Date: Tue, 16 Jul 2013 22:21:45 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [libdc] Fwd: libdc1394 and ladybug3
References: <CAMpL_JFUVFuMgkhgo2kjfRgUbM64F+Bd38jcpdNDPZaaiB0QFw@mail.gmail.com>	<CAMpL_JGe85KEsJi7vSJLJN3-mTmU8u7SMZNMMEOtKzZHFqEu9w@mail.gmail.com>	<20130615103958.38e6eaa5@stein>	<CAMpL_JGkMZXAoZSPv8FJZV09tyD=2o+yd1Dq_xVsu_48+Sk-Gg@mail.gmail.com>	<CAE7CMYqAyo2H9==H9D-cMxnhOW3Wdg2njwAVeu==vE9gssc4Fw@mail.gmail.com>	<CAMpL_JGbQDaz01hvyYCzXfPZOjwAfVY+UBUty2gMhCVbtbXjyg@mail.gmail.com>	<CAMpL_JFXoEY-pw7XDjBkTTM-RO6g80+P1SQUK6yXXHaoCCTACA@mail.gmail.com>	<CAE7CMYqw74sKCpDAqFbB=NNCsXTArFcF0XJUN_hJqRhGuxLjMg@mail.gmail.com>	<20130621082040.2ea765f7@stein>
	<20130621083053.638adc2b@stein>	<CAMpL_JEBQO1FGWWTVY2PfCinaxRvfV8GH65CCn3MOkKDxoWvBA@mail.gmail.com>	<CAMpL_JGDdSipAignOToOKNdzKD1kzT_GATTPUZqTke7ssREdXQ@mail.gmail.com>	<CAMpL_JE2KKkVm+ECVwmBXUGO=BuiEvqJKbRxi6pDBA_xMshrfg@mail.gmail.com>	<20130707092614.0476691d@stein>	<CAMpL_JE0iZ2ZfBEG45XPdzS=dgBsUF_ERxEYiJ111KX-W7LZxw@mail.gmail.com>	<20130716151644.2989163c@stein>
	<51E556E9.20204@ladisch.de>
In-Reply-To: <51E556E9.20204@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Josep Bosch <jep250@gmail.com>, David Moore <david.moore@gmail.com>, linux1394-devel@lists.sf.net, stepan.salenikovich@gmail.com, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

I wrote:
> [...]
> This is definitely the problem; libdc1394 assumes that every iso
> interrupt event corresponds to an interrupt packet.
>
> This is a regression; we must use the old behaviour by default.
> However, we should be able to use the cdev ABI version as a switch.
>
> I'll write a patch ...

Josep, Stepan, please try this patch, if possible:

---
 include/linux/firewire.h     |    1 +
 drivers/firewire/core-cdev.c |    3 +++
 drivers/firewire/ohci.c      |   10 ++++++++--
 3 files changed, 12 insertions(+), 2 deletions(-)

--- a/include/linux/firewire.h
+++ b/include/linux/firewire.h
@@ -442,5 +442,6 @@ struct fw_iso_context {
 	int type;
 	int channel;
 	int speed;
+	bool drop_overflow_headers;
 	size_t header_size;
 	union {
--- a/drivers/firewire/core-cdev.c
+++ b/drivers/firewire/core-cdev.c
@@ -54,6 +54,7 @@
 #define FW_CDEV_KERNEL_VERSION			5
 #define FW_CDEV_VERSION_EVENT_REQUEST2		4
 #define FW_CDEV_VERSION_ALLOCATE_REGION_END	4
+#define FW_CDEV_VERSION_AUTO_FLUSH_ISO_OVERFLOW	5

 struct client {
 	u32 version;
@@ -1005,6 +1006,8 @@ static int ioctl_create_iso_context(struct client *client, union ioctl_arg *arg)
 			a->channel, a->speed, a->header_size, cb, client);
 	if (IS_ERR(context))
 		return PTR_ERR(context);
+	if (client->version < FW_CDEV_VERSION_AUTO_FLUSH_ISO_OVERFLOW)
+		context->drop_overflow_headers = true;

 	/* We only support one context at this time. */
 	spin_lock_irq(&client->lock);
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -2800,8 +2800,11 @@ static void copy_iso_headers(struct iso_context *ctx, const u32 *dma_hdr)
 {
 	u32 *ctx_hdr;

-	if (ctx->header_length + ctx->base.header_size > PAGE_SIZE)
+	if (ctx->header_length + ctx->base.header_size > PAGE_SIZE) {
+		if (ctx->base.drop_overflow_headers)
+			return;
 		flush_iso_completions(ctx);
+	}

 	ctx_hdr = ctx->header + ctx->header_length;
 	ctx->last_timestamp = (u16)le32_to_cpu((__force __le32)dma_hdr[0]);
@@ -2966,8 +2969,11 @@ static int handle_it_packet(struct context *context,
 	if (ctx->base.auto_dma_sync)
 		sync_it_packet_for_cpu(context, d);

-	if (ctx->header_length + 4 > PAGE_SIZE)
+	if (ctx->header_length + 4 > PAGE_SIZE) {
+		if (ctx->base.drop_overflow_headers)
+			return 1;
 		flush_iso_completions(ctx);
+	}

 	ctx_hdr = ctx->header + ctx->header_length;
 	ctx->last_timestamp = le16_to_cpu(last->res_count);

