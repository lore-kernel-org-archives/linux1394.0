Message-ID: <510744CA.5030109@linux-ipv6.org>
Date: Tue, 29 Jan 2013 12:40:58 +0900
From: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>
MIME-Version: 1.0
Subject: [PATCH] staging/fwserial: Fix endian issue in unit directory.
Content-Type: text/plain; charset=ISO-2022-JP
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: peter@hurleysoftware.com
Cc: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>, linux1394-devel@lists.sourceforge.net

Signed-off-by: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>
---
 drivers/staging/fwserial/fwserial.c |   10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/staging/fwserial/fwserial.c b/drivers/staging/fwserial/fwserial.c
index d03a7f5..0234d76 100644
--- a/drivers/staging/fwserial/fwserial.c
+++ b/drivers/staging/fwserial/fwserial.c
@@ -2513,14 +2513,24 @@ static struct fw_driver fwserial_driver = {
 #define FW_ROM_DESCRIPTOR(ofs)	(((CSR_LEAF | CSR_DESCRIPTOR) << 24) | (ofs))
 
 struct fwserial_unit_directory_data {
+#ifdef __LITTLE_ENDIAN
 	u16	crc;
 	u16	len;
+#else
+	u16	len;
+	u16	crc;
+#endif
 	u32	unit_specifier;
 	u32	unit_sw_version;
 	u32	unit_addr_offset;
 	u32	desc1_ofs;
+#ifdef __LITTLE_ENDIAN
 	u16	desc1_crc;
 	u16	desc1_len;
+#else
+	u16	desc1_len;
+	u16	desc1_crc;
+#endif
 	u32	desc1_data[5];
 } __packed;
 
-- 
1.7.9.5




