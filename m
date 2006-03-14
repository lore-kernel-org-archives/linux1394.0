Subject: Re: [RFC] Broken SBP-2 devices
References: <m33bhll3k9.fsf_-_@localhost.localdomain>
	<4416B19F.7040601@s5r6.in-berlin.de>
	<m3irqhxjw1.fsf@localhost.localdomain>
	<4416E069.9000702@s5r6.in-berlin.de>
From: Mathieu Chouquet-Stringer <ml2news@free.fr>
In-Reply-To: <4416E069.9000702@s5r6.in-berlin.de>
Message-ID: <m3d5goy7yw.fsf@localhost.localdomain>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 14 14:32:01 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, bcollins@debian.org

stefanr@s5r6.in-berlin.de (Stefan Richter) writes:
> [...]
> ...or something more elegant.
> 
> Plus the necessary additions in sbp2.h and sbp2scsi_slave_configure().

What about the following?

I haven't had time to try 2.6.12 or 2.6.13 yet. They're compiled, I just
have to reboot my box now...

--- linux-2.6-devel/drivers/ieee1394/sbp2.h.orig	2006-03-14 22:18:13.000000000 +0100
+++ linux-2.6-devel/drivers/ieee1394/sbp2.h	2006-03-14 22:59:05.000000000 +0100
@@ -272,6 +272,19 @@ struct sbp2_command_info {
 #define SBP2_BREAKAGE_128K_MAX_TRANSFER	0x1
 #define SBP2_BREAKAGE_INQUIRY_36	0x2
 #define SBP2_BREAKAGE_MODE_SENSE_8	0x4
+#define SBP2_BREAKAGE_FIX_CAPACITY	0x8
+
+struct sbp2_match_breakage {
+	u32 vendor_id;
+	u32 model_id;
+	u32 firmware_revision;
+	unsigned workaround_flags;
+};
+#define for_each_breakage(breakage, breakage_list)		\
+	for (breakage = breakage_list; breakage->vendor_id	\
+			|| breakage->model_id			\
+			|| breakage->firmware_revision;		\
+			breakage++)
 
 struct sbp2scsi_host_info;
 
--- linux-2.6-devel/drivers/ieee1394/sbp2.c.orig	2006-03-14 22:18:13.000000000 +0100
+++ linux-2.6-devel/drivers/ieee1394/sbp2.c	2006-03-14 23:27:10.000000000 +0100
@@ -269,13 +269,37 @@ static struct hpsb_protocol_driver sbp2_
  * List of device firmwares which require workarounds.
  * Yields a few false positives but did not break other devices so far.
  */
-const static u32 sbp2_breakage_list[] = {
+const static struct sbp2_match_breakage sbp2_breakage_list[] = {
 	/* TSB42AA9 */
-	0x00002800, SBP2_BREAKAGE_INQUIRY_36 | SBP2_BREAKAGE_MODE_SENSE_8,
+	{
+		.vendor_id		= 0,
+		.model_id		= 0,
+		.firmware_revision	= 0x00002800,
+		.workaround_flags	= SBP2_BREAKAGE_INQUIRY_36
+						| SBP2_BREAKAGE_MODE_SENSE_8,
+	},
 	/* some Initio bridges */
-	0x00000200, SBP2_BREAKAGE_INQUIRY_36,
+	{
+		.vendor_id		= 0,
+		.model_id		= 0,
+		.firmware_revision	= 0x00000200,
+		.workaround_flags	= SBP2_BREAKAGE_INQUIRY_36,
+	},
 	/* Symbios bridge */
-	0x00a0b800, SBP2_BREAKAGE_128K_MAX_TRANSFER
+	{
+		.vendor_id		= 0,
+		.model_id		= 0,
+		.firmware_revision	= 0x00a0b800,
+		.workaround_flags	= SBP2_BREAKAGE_128K_MAX_TRANSFER,
+	},
+	/* Apple iPod */
+	{
+		.vendor_id		= 0x000a27,
+		.model_id		= 0x00007e,
+		.firmware_revision	= 0,
+		.workaround_flags	= SBP2_BREAKAGE_FIX_CAPACITY,
+	},
+	{}
 };
 
 /**************************************
@@ -1483,7 +1507,7 @@ static void sbp2_parse_unit_directory(st
 	u64 management_agent_addr;
 	u32 command_set_spec_id, command_set, unit_characteristics,
 	    firmware_revision, workarounds;
-	int i;
+	struct sbp2_match_breakage *breakage;
 
 	SBP2_DEBUG("sbp2_parse_unit_directory");
 
@@ -1550,11 +1574,19 @@ static void sbp2_parse_unit_directory(st
 	workarounds  = force_inquiry_hack & 1 ? SBP2_BREAKAGE_INQUIRY_36 : 0;
 	workarounds |= force_inquiry_hack & 2 ? SBP2_BREAKAGE_MODE_SENSE_8 : 0;
 
-	for (i = 0; i < ARRAY_SIZE(sbp2_breakage_list) / 2; i += 2)
-		if ((firmware_revision & 0xffff00) == sbp2_breakage_list[i]) {
-			workarounds |= sbp2_breakage_list[i+1];
-			break;
-		}
+	for_each_breakage(breakage, (struct sbp2_match_breakage *) sbp2_breakage_list) {
+		if (breakage->firmware_revision &&
+			(firmware_revision & 0xffff00) != breakage->firmware_revision)
+				continue;
+		if (breakage->vendor_id &&
+			(ud->vendor_id ? ud->vendor_id : ud->ne->vendor_id)
+			!= breakage->vendor_id)
+				continue;
+		if (breakage->model_id && ud->model_id != breakage->model_id)
+				continue;
+		workarounds |= breakage->workaround_flags;
+		break;
+	}
 
 	if (workarounds)
 		SBP2_INFO("Workarounds enabled for node " NODE_BUS_FMT ": "
@@ -2483,6 +2515,8 @@ static int sbp2scsi_slave_configure(stru
 	sdev->use_10_for_rw = 1;
 	sdev->use_10_for_ms = 1;
 
+	if (scsi_id->workarounds & SBP2_BREAKAGE_FIX_CAPACITY)
+		sdev->fix_capacity = 1;
 	if (sdev->type == TYPE_DISK &&
 	    scsi_id->workarounds & SBP2_BREAKAGE_MODE_SENSE_8)
 		sdev->skip_ms_page_8 = 1;


-- 
Mathieu Chouquet-Stringer



