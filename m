Message-ID: <4D5BA35D.4070702@ladisch.de>
Date: Wed, 16 Feb 2011 11:13:49 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ALSA: add LaCie Firewire Speakers/Griffin FireWave
	surround driver
References: <4D46933D.5050609@ladisch.de> <4D4FB7C8.7090501@ladisch.de>
	<4D4FB7F6.8000801@ladisch.de> <4D53B412.9020201@ladisch.de>
	<20110210221918.GN17349@redhat.com> <4D54E78D.3060100@ladisch.de>
	<20110214211629.GP17349@redhat.com> <4D5A3E57.1020800@ladisch.de>
	<20110215222552.GT17349@redhat.com>
In-Reply-To: <20110215222552.GT17349@redhat.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> I have not yet managed to map out how the volume control(s) work(s).

If you do, you can try the untested patch below, after adjusting the
appropriate command bytes, and probably replacing u16 with s16.
(I'm going to add mute later.)


Regards,
Clemens


--- a/sound/firewire/speakers.c
+++ b/sound/firewire/speakers.c
@@ -12,6 +12,7 @@
 #include <linux/mod_devicetable.h>
 #include <linux/mutex.h>
 #include <linux/slab.h>
+#include <sound/control.h>
 #include <sound/core.h>
 #include <sound/initval.h>
 #include <sound/pcm.h>
@@ -50,6 +51,8 @@ struct fwspk {
 	struct cmp_connection connection;
 	struct amdtp_out_stream stream;
 	bool stream_running;
+	u16 volume_min; /* XXX signed? */
+	u16 volume_max;
 };
 
 MODULE_DESCRIPTION("FireWire speakers driver");
@@ -357,6 +360,138 @@ static int fwspk_create_pcm(struct fwspk *fwspk)
 	return 0;
 }
 
+#define CTL_ATTR_MIN		0x02
+#define CTL_ATTR_MAX		0x03
+#define CTL_ATTR_CURRENT	0x10
+static int fwspk_volume_command(struct fwspk *fwspk, unsigned int ctl_attr,
+				u16 *value, bool set)
+{
+	u8 *buf;
+	int err;
+
+	buf = kmalloc(12, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+
+	if (set)
+		buf[0] = 0x00;	/* AV/C, CONTROL */
+	else
+		buf[0] = 0x01;	/* AV/C, STATUS */
+	buf[1] = 0x08;		/* audio unit 0 */
+	buf[2] = 0xb8;		/* FUNCTION BLOCK */
+	buf[3] = 0x81;		/* function block type: feature */
+	buf[4] = 0x00;		/* function block ID */
+	buf[5] = ctl_attr;	/* control attribute */
+	buf[6] = 0x02;		/* selector length */
+	buf[7] = 0x00;		/* audio channel number */
+	buf[8] = 0x02;		/* control selector: volume */
+	buf[9] = 0x02;		/* control data length */
+	if (set) {
+		buf[10] = *value >> 8;
+		buf[11] = *value;
+	} else {
+		buf[10] = 0;
+		buf[11] = 0;
+	}
+
+	err = fcp_avc_transaction(fwspk->unit, buf, 12, buf, 12, 0xfe);
+	if (err < 0)
+		goto error;
+	if (err < 12) {
+		dev_err(&fwspk->unit->device, "short FCP response\n");
+		err = -EIO;
+		goto error;
+	}
+	if (set && buf[0] != 0x09 /* ACCEPTED */) {
+		dev_err(&fwspk->unit->device, "setting volume failed\n");
+		err = -EIO;
+		goto error;
+	}
+	if (!set && buf[0] != 0x0c /* STABLE */) {
+		dev_err(&fwspk->unit->device, "reading volume failed\n");
+		err = -EIO;
+		goto error;
+	}
+	if (!set)
+		*value = (buf[10] << 8) | buf[11];
+
+	err = 0;
+
+error:
+	kfree(buf);
+
+	return err;
+}
+
+static int fwspk_volume_info(struct snd_kcontrol *control,
+			     struct snd_ctl_elem_info *info)
+{
+	struct fwspk *fwspk = control->private_data;
+
+	info->type = SNDRV_CTL_ELEM_TYPE_INTEGER;
+	info->count = 1;
+	info->value.integer.min = fwspk->volume_min;
+	info->value.integer.max = fwspk->volume_max;
+	return 0;
+}
+
+static int fwspk_volume_get(struct snd_kcontrol *control,
+			    struct snd_ctl_elem_value *value)
+{
+	struct fwspk *fwspk = control->private_data;
+	u16 volume;
+	int err;
+
+	err = fwspk_volume_command(fwspk, CTL_ATTR_CURRENT, &volume, false);
+	if (err < 0)
+		return err;
+	value->value.integer.value[0] = volume;
+	return 0;
+}
+
+static int fwspk_volume_put(struct snd_kcontrol *control,
+			    struct snd_ctl_elem_value *value)
+{
+	struct fwspk *fwspk = control->private_data;
+	u16 volume;
+	int err;
+
+	volume = value->value.integer.value[0];
+	if (volume < fwspk->volume_min || volume > fwspk->volume_max)
+		return -EINVAL;
+	err = fwspk_volume_command(fwspk, CTL_ATTR_CURRENT, &volume, true);
+	if (err < 0)
+		return err;
+	return 1;
+}
+
+static int fwspk_create_mixer(struct fwspk *fwspk)
+{
+	static const struct snd_kcontrol_new control = {
+		.iface = SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name = "PCM Playback Volume",
+		.info = fwspk_volume_info,
+		.get = fwspk_volume_get,
+		.put = fwspk_volume_put,
+	};
+	int err;
+
+	err = fwspk_volume_command(fwspk, CTL_ATTR_MIN,
+				   &fwspk->volume_min, false);
+	if (err < 0)
+		return 0;
+	err = fwspk_volume_command(fwspk, CTL_ATTR_MAX,
+				   &fwspk->volume_max, false);
+	if (err < 0)
+		return 0;
+
+	err = snd_ctl_add(fwspk->card, snd_ctl_new1(&control, fwspk));
+	if (err < 0)
+		return err;
+
+	return 0;
+}
+
 static u32 fwspk_read_firmware_version(struct fw_unit *unit)
 {
 	__be32 data;
@@ -459,6 +594,10 @@ static int __devinit fwspk_probe(struct device *unit_dev)
 	if (err < 0)
 		goto error;
 
+	err = fwspk_create_mixer(fwspk);
+	if (err < 0)
+		goto error;
+
 	err = snd_card_register(card);
 	if (err < 0)
 		goto error;



