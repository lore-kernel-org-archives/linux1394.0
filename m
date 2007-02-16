From: =?utf-8?q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>
Subject: [PATCH] Use correct payload pointer when demarshalling incoming
	requests.
Date: Fri, 16 Feb 2007 17:34:37 -0500
Message-Id: <11716652983965-git-send-email-krh@redhat.com>
In-Reply-To: <11716652973868-git-send-email-krh@redhat.com>
References: <11716652912477-git-send-email-krh@redhat.com>
	<11716652973868-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

---
 drivers/firewire/fw-transaction.c |    2 +-
 1 files changed, 1 insertions(+), 1 deletions(-)

diff --git a/drivers/firewire/fw-transaction.c b/drivers/firewire/fw-transaction.c
index 5394569..abc37fa 100644
--- a/drivers/firewire/fw-transaction.c
+++ b/drivers/firewire/fw-transaction.c
@@ -575,7 +575,7 @@ allocate_request(struct fw_packet *p)
 	request->ack = p->ack;
 	request->length = length;
 	if (data)
-		memcpy(request->data, p->payload, length);
+		memcpy(request->data, data, length);
 
 	memcpy(request->request_header, p->header, sizeof p->header);
 
-- 
1.4.4.2




