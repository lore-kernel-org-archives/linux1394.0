Message-ID: <45E01747.4090706@s5r6.in-berlin.de>
Date: Sat, 24 Feb 2007 11:45:27 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ISO/IEC 13213-1994?
References: <45D72D67.2090506@s5r6.in-berlin.de>
	<45DAE6FF.3020003@raytheon.com>
In-Reply-To: <45DAE6FF.3020003@raytheon.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Robert Crocombe <rwcrocombe@raytheon.com>
Cc: linux1394-devel@lists.sourceforge.net, Michael Scholles <scholles@ipms.fraunhofer.de>, Ben Collins <ben.collins@ubuntu.com>

Michael Scholles wrote on 2007-02-19:
> we have a copy of ISO 13213, but I cannot find the term "Discovery ID"
> there. But since it is a paper copy and I didn't read it line by line
> now, this might be an oversight by myself. This shall be one of the
> various ConfigROM entries?

Robert Crocombe wrote on 2007-02-20:
> The PDF is simply a bunch of images, i.e. not searchable, but I looked
> through it and saw no mention of "Discovery ID".  1212-1991 is the same.

Thanks to you both for looking it up. Maybe the term is very well hidden,
or it existed in P1212 drafts but was omitted later (and the editors of
SAM = SCSI Architecture Model didn't notice) or whatever.

According to SAM annex A, an SBP(-3) target has an 11 bytes long target
port identifier and of course a 2 bytes long logical unit identifier
(LUN). The target port identifier is the concatenation of the node's
EUI-64 (8 bytes) and the mysterious Discovery ID. What could that 3 bytes
long identifier be? Could be something implicit rather than an explicit
ROM entry. Could be a unique property of a target on a node which
implements multiple targets, not just multiple logical units.

The reason why I asked was because I was curious how close our sbp2
driver's sysfs attribute "ieee1394_id" comes to SAM's canonical
identifiers. This attribute is printed as ${EUI_64}:${UD_ID}:${LUN}.
The first and last directly match the 1st portion of SAM's target port ID
and SAM's LUN. The middle portion is computed by the ieee1394 driver's
nodemgr when it examines a node's unit directories. This UD ID is simply
counted up from zero in the order in which nodemgr comes across unit
directories, including unit directories within unit directories.

BTW, the present form of sbp2's sysfs attribute was added by this
linux1394.org Subversion commit:

r1139 | bcollins | 2004-02-19 16:59:44 +0100 (Thu, 19 Feb 2004) | 2 lines

Some cleanups, and a better, more unique id for ieee1394_id attribute.
[...]
@@ -2866,10 +2868,11 @@
         return "SCSI emulation for IEEE-1394 SBP-2 Devices";
 }

-static ssize_t sbp2_sysfs_ieee1394_guid_show(struct device *dev, char *buf)
+static ssize_t sbp2_sysfs_ieee1394_id_show(struct device *dev, char *buf)
 {
 	struct scsi_device *sdev;
 	struct scsi_id_instance_data *scsi_id;
+	int lun;

 	if (!(sdev = to_scsi_device(dev)))
 		return 0;
@@ -2877,13 +2880,18 @@
 	if (!(scsi_id = sdev->hostdata))
 		return 0;

-	return sprintf(buf, "%016Lx\n", (unsigned long long)scsi_id->ne->guid);
+	if (scsi_id->sbp2_device_type_and_lun == SBP2_DEVICE_TYPE_LUN_UNINITIALIZED)
+		lun = 0;
+	else
+		lun = ORB_SET_LUN(scsi_id->sbp2_device_type_and_lun);
+
+	return sprintf(buf, "%016Lx:%d:%d\n", (unsigned long long)scsi_id->ne->guid,
+		       scsi_id->ud->id, lun);
 }
[...]

Ben, am I right when I assume that you didn't have more inside knowledge
about the Discovery ID than we do? Would be strange if the authors of
P1212 or SAM reserved 3 bytes for a count of all unit directories on a
node. Could be a CSR offset though.
-- 
Stefan Richter
-=====-=-=== --=- ==---
http://arcgraph.de/sr/



