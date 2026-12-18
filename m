Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.85.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584339;
	b=XOsittkwt8/ARwAKRr4Tu0rGVJxyKvePnm7er9da6jZSYaMP01G1YtstHwt9tOn/K35j
	 yJVxsyE5MgMfEiRr7hD1ayMqefenXKiEAm4g599ocdaBFVYl7yEN31QGc0WIDy0Rv595c
	 4w6njg1Pe6HlONz54C77i5/UJbV+0ewXqG6TXSe7WALBhc8NZKUq+xFAgMeo7Ykv/HoMZ
	 NQmIiWtY0MqfZQM3zNDfdhbJMVst0UtlzMMT3T8kkPtN44Id0x3SG1PYHVLeU3J6pFItg
	 8gJgpwsHukzuV7i5WnUTMfnqsr+Lik7uDMWdoUAdP6PLctKTNHqWftgdbVmb19Hgn1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584339;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=4YXPhYjuN4iwkHYu+xSYQBgK7yypZYWeJEkpIupgeLs=;
	b=Q16r5g3FjjZKs/OSTQfptXQwUSlQusO9A4Ho6a2T8zXzCKYes5urj6t8H8BWmHf1Qz3d
	 5AF5S0OG64clD5XVWdZHevhsuUe7/Z9MReeKEZor8+GKlV4aMcbWrJQzVKgmAhZE/dk4Y
	 OD+YftCrSYwc/t5Tc11wmuMrkUuz2OdgCkPQiJlwdb6SBjxnt1zSKdxQcoD7TBeYhUaGp
	 iB90L8/ASy/0YmEfvtfdyWfFP0g9O0BJK83XmqXtSzWYYUEphsFjbULaVkv8Uc++kknnz
	 v+adKAYrsWOMNmHcKTFJxJeRJld5JuR8sxQFflIsTGoVkpbG8SI66WWdyma42puSBWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=danielvonmitschke.com;
	spf=pass smtp.mailfrom=em901383.danielvonmitschke.com;
	dkim=pass header.d=danielvonmitschke.com header.i=@danielvonmitschke.com header.a=rsa-sha256 header.s=s901383 header.b=ZI9a2QpR;
	arc=none smtp.remote-ip=158.120.85.99
Received: from e3i355.smtp2go.com (e3i355.smtp2go.com [158.120.85.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF1A606A32E
	for <linux1394@lists.linux.dev>; Fri, 18 Dec 2026 08:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EF1A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=danielvonmitschke.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em901383.danielvonmitschke.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=danielvonmitschke.com header.i=@danielvonmitschke.com header.a=rsa-sha256 header.s=s901383 header.b=ZI9a2QpR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=danielvonmitschke.com; i=@danielvonmitschke.com; q=dns/txt;
 s=s901383; t=1797584331; h=from : subject : to : message-id : date :
 list-unsubscribe : list-unsubscribe-post;
 bh=4YXPhYjuN4iwkHYu+xSYQBgK7yypZYWeJEkpIupgeLs=;
 b=ZI9a2QpRE7ygYeAzYHxI2Vi84+W1el1+z3kGG1o8iv+EVSywxFhz30q4KAZBqdFSjzr/u
 3D7xLe6cBW0gPejI4XQ9iX9/caSjwxV8OarjiPt/wQfB8An34rl99X7epZew5CpAqkEkWQz
 mvXE5xjlzlUUGaH1YuvHQF92iMmooZxK3qKKwP8yVzwgUt6W8hVyOEZuMNzZwoQrp1xJeoJ
 O0j3ANt9Y1ICSaX08kirz4SG0DHoqpX70UMylICbuT8kiZy0j9+R2V4OFpa9gZetj9lTr3a
 PTCNz51NiTJN1CFSmDLDLSp0IMiRMu5oRsfiMtCj5UkbmthsyQBA1Wle+aKw==
Received: from [10.27.245.57] (helo=localhost.localdomain)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA512__CHACHA20_POLY1305:256:X25519)
	(Exim 4.100.3)
	(envelope-from <hello@danielvonmitschke.com>)
	id 1xeTna-AIkwcC8olCv-6Krr;
	Fri, 18 Dec 2026 08:58:46 +0000
From: Daniel von Mitschke <hello@danielvonmitschke.com>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: Takashi Sakamoto <takaswie@kernel.org>,
	linux1394@lists.linux.dev,
	linux1394-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Daniel von Mitschke <hello@danielvonmitschke.com>
Subject: [PATCH v2] firewire: sbp2: use coherent DMA for the management ORB login response
Date: Fri, 18 Dec 2026 09:57:40 +0100
Message-ID: <20261218085740.86012-1-hello@danielvonmitschke.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218001133.GA184862@sakamocchi.jp>
References: <20261218001133.GA184862@sakamocchi.jp>
X-Mailing-List: linux1394@lists.linux.dev
List-Id: <linux1394.lists.linux.dev>
List-Post: <mailto:linux1394@lists.linux.dev>
List-Help: <mailto:linux1394+help@lists.linux.dev>
List-Subscribe: <mailto:linux1394+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux1394+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux1394+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 901383m:901383afVN8WO:901383sK8l8FgxRg
X-smtpcorp-track: XQpXnBdZKzdG.7KB_-wSUjDEi.hdpzEgnT21c

On systems where DMA is not cache-coherent, logging in to an SBP-2 device
over a PCIe FireWire controller (observed on the Raspberry Pi 5, BCM2712)
fails: the management ORB for the login completes, but the login response
read back by the driver is corrupted. The response carries the command
block agent base address and the login ID, so with a bad response no
further ORBs can be sent and the device never becomes usable.

sbp2_send_management_orb() obtains the response buffer by calling
dma_map_single() on &orb->response, a field embedded in the larger
kmalloc()'d struct sbp2_management_orb that the CPU accesses while the
DMA is in flight. On a non-coherent platform this is unsafe:
&orb->response is not a cache-line exclusive buffer, so the required
cache maintenance can corrupt the DMA'd-in response.

Allocate the response buffer with dma_alloc_coherent() instead, copy it
into orb->response once the ORB has completed, and free it. This makes
login reliable on non-coherent platforms; on cache-coherent platforms
the behaviour is unchanged.

The function also runs for a reconnect, while I/O to the device is
stalled, so memory reclaim must not issue I/O from it. The ORB was
therefore allocated with GFP_NOIO. On arm64 with non-coherent DMA,
dma_alloc_coherent() remaps the buffer with vmap(), which allocates
internally with GFP_KERNEL regardless of the caller's flags. Enter a
memalloc_noio_save() scope for the whole function instead, which also
covers such nested allocations, and allocate both the ORB and the
response buffer with GFP_KERNEL inside it.

Signed-off-by: Daniel von Mitschke <hello@danielvonmitschke.com>
---
Changes in v2:
- Enter a memalloc_noio_save() scope for the whole function and
  allocate both the ORB (kzalloc_obj()) and the response buffer with
  GFP_KERNEL inside it, instead of passing GFP_NOIO, so that the
  allocation nested in dma_alloc_coherent() (vmap() on non-coherent
  arm64) is covered as well (Takashi Sakamoto).
- Rebased onto for-linus.

Tested on a Raspberry Pi 5 (6.18 kernel, same change with kzalloc()):
v2 builds without warnings and the module loads and unloads cleanly.
No SBP-2 device was within reach today; I will repeat the v1 test
(bus resets, unload and reload, INQUIRY) on the Flextight X1 tonight
and report the result in this thread.

v1: https://lore.kernel.org/linux1394/20261207194510.2318-1-hello@danielvonmitschke.com/

 drivers/firewire/sbp2.c | 34 +++++++++++++++++++++++-----------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/drivers/firewire/sbp2.c b/drivers/firewire/sbp2.c
index 47dc3d8da8..d4ac9d0a86 100644
--- a/drivers/firewire/sbp2.c
+++ b/drivers/firewire/sbp2.c
@@ -31,6 +31,7 @@
 #include <linux/module.h>
 #include <linux/moduleparam.h>
 #include <linux/scatterlist.h>
+#include <linux/sched/mm.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
 #include <linux/string.h>
@@ -551,22 +552,30 @@ static int sbp2_send_management_orb(struct sbp2_logical_unit *lu, int node_id,
 {
 	struct fw_device *device = target_parent_device(lu->tgt);
 	struct sbp2_management_orb *orb;
-	unsigned int timeout;
+	unsigned int timeout, noio_flags;
+	__be32 *response_buf;
 	int retval = -ENOMEM;
 
 	if (function == SBP2_LOGOUT_REQUEST && fw_device_is_shutdown(device))
 		return 0;
 
-	orb = kzalloc_obj(*orb, GFP_NOIO);
+	/*
+	 * A reconnect runs while I/O to the device is stalled, so memory
+	 * reclaim must not issue I/O here. A scope also covers allocations
+	 * nested in dma_alloc_coherent().
+	 */
+	noio_flags = memalloc_noio_save();
+
+	orb = kzalloc_obj(*orb, GFP_KERNEL);
 	if (orb == NULL)
-		return -ENOMEM;
+		goto fail_alloc_orb;
 
 	kref_init(&orb->base.kref);
-	orb->response_bus =
-		dma_map_single(device->card->device, &orb->response,
-			       sizeof(orb->response), DMA_FROM_DEVICE);
-	if (dma_mapping_error(device->card->device, orb->response_bus))
-		goto fail_mapping_response;
+	response_buf = dma_alloc_coherent(device->card->device,
+					  sizeof(orb->response),
+					  &orb->response_bus, GFP_KERNEL);
+	if (!response_buf)
+		goto fail_alloc_response;
 
 	orb->request.response.high = 0;
 	orb->request.response.low  = cpu_to_be32(orb->response_bus);
@@ -633,12 +642,15 @@ static int sbp2_send_management_orb(struct sbp2_logical_unit *lu, int node_id,
 	dma_unmap_single(device->card->device, orb->base.request_bus,
 			 sizeof(orb->request), DMA_TO_DEVICE);
  fail_mapping_request:
-	dma_unmap_single(device->card->device, orb->response_bus,
-			 sizeof(orb->response), DMA_FROM_DEVICE);
- fail_mapping_response:
+	memcpy(orb->response, response_buf, sizeof(orb->response));
+	dma_free_coherent(device->card->device, sizeof(orb->response),
+			  response_buf, orb->response_bus);
+ fail_alloc_response:
 	if (response)
 		memcpy(response, orb->response, sizeof(orb->response));
 	kref_put(&orb->base.kref, free_orb);
+ fail_alloc_orb:
+	memalloc_noio_restore(noio_flags);
 
 	return retval;
 }
-- 
2.54.0 (Apple Git-157)

