Date: Sun, 2 Jan 2011 15:15:41 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [unfinished patch] ALSA: add driver for microphone of Apple iSight
	webcam (FireWire version)
Message-ID: <20110102151541.2073414f@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

The patch below was written in August 2010 and then sat there catching
dust.  Maybe this is actually going to be finished someday.  The minor
detail of PCM methods is still missing.  Hence I am not posting this to
alsa-devel yet.

I heard /somebody/ already wrote a gstreamer + firewire-cdev based
userspace driver for the iSight audio unit.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/firewire/Kconfig    |    6 +
 drivers/firewire/core-iso.c |    1 +
 drivers/firewire/core.h     |    3 -
 include/linux/firewire.h    |    3 +
 sound/Kconfig               |    2 +
 sound/Makefile              |    2 
 sound/firewire/Kconfig      |   25 +++
 sound/firewire/Makefile     |    3 +
 sound/firewire/isight.c     |  355 ++++++++++++++++++++++++++++++++++++
 9 files changed, 396 insertions(+), 4 deletions(-)

Index: b/drivers/firewire/Kconfig
===================================================================
--- a/drivers/firewire/Kconfig
+++ b/drivers/firewire/Kconfig
@@ -61,6 +61,12 @@ config FIREWIRE_NET
 	  To compile this driver as a module, say M here:  The module will be
 	  called firewire-net.
 
+if FIREWIRE
+comment "There are more FireWire drivers in the following menus:"
+comment "...Multimedia support/ DVB/ATSC adapters"
+comment "...Sound card support/ Advanced Linux Sound Architecture/ FireWire sound devices"
+endif
+
 config FIREWIRE_NOSY
 	tristate "Nosy - a FireWire traffic sniffer for PCILynx cards"
 	depends on PCI
Index: b/drivers/firewire/core-iso.c
===================================================================
--- a/drivers/firewire/core-iso.c
+++ b/drivers/firewire/core-iso.c
@@ -362,3 +362,4 @@ void fw_iso_resource_manage(struct fw_ca
 		*channel = ret;
 	}
 }
+EXPORT_SYMBOL(fw_iso_resource_manage);
Index: b/drivers/firewire/core.h
===================================================================
--- a/drivers/firewire/core.h
+++ b/drivers/firewire/core.h
@@ -147,9 +147,6 @@ void fw_node_event(struct fw_card *card,
 /* -iso */
 
 int fw_iso_buffer_map(struct fw_iso_buffer *buffer, struct vm_area_struct *vma);
-void fw_iso_resource_manage(struct fw_card *card, int generation,
-			    u64 channels_mask, int *channel, int *bandwidth,
-			    bool allocate, __be32 buffer[2]);
 
 
 /* -topology */
Index: b/include/linux/firewire.h
===================================================================
--- a/include/linux/firewire.h
+++ b/include/linux/firewire.h
@@ -441,5 +441,8 @@ int fw_iso_context_start(struct fw_iso_c
 			 int cycle, int sync, int tags);
 int fw_iso_context_stop(struct fw_iso_context *ctx);
 void fw_iso_context_destroy(struct fw_iso_context *ctx);
+void fw_iso_resource_manage(struct fw_card *card, int generation,
+			    u64 channels_mask, int *channel, int *bandwidth,
+			    bool allocate, __be32 buffer[2]);
 
 #endif /* _LINUX_FIREWIRE_H */
Index: b/sound/Kconfig
===================================================================
--- a/sound/Kconfig
+++ b/sound/Kconfig
@@ -97,6 +97,8 @@ source "sound/sh/Kconfig"
 # here assuming USB is defined before ALSA
 source "sound/usb/Kconfig"
 
+source "sound/firewire/Kconfig"
+
 # the following will depend on the order of config.
 # here assuming PCMCIA is defined before ALSA
 source "sound/pcmcia/Kconfig"
Index: b/sound/Makefile
===================================================================
--- a/sound/Makefile
+++ b/sound/Makefile
@@ -6,7 +6,7 @@ obj-$(CONFIG_SOUND_PRIME) += sound_firmw
 obj-$(CONFIG_SOUND_PRIME) += oss/
 obj-$(CONFIG_DMASOUND) += oss/
 obj-$(CONFIG_SND) += core/ i2c/ drivers/ isa/ pci/ ppc/ arm/ sh/ synth/ usb/ \
-	sparc/ spi/ parisc/ pcmcia/ mips/ soc/ atmel/
+	firewire/ sparc/ spi/ parisc/ pcmcia/ mips/ soc/ atmel/
 obj-$(CONFIG_SND_AOA) += aoa/
 
 # This one must be compilable even if sound is configured out
Index: b/sound/firewire/Kconfig
===================================================================
--- /dev/null
+++ b/sound/firewire/Kconfig
@@ -0,0 +1,25 @@
+menuconfig SND_FIREWIRE
+	bool "FireWire sound devices"
+	depends on FIREWIRE
+	default y
+	help
+	  Support for sound devices connected via FireWire.
+
+if SND_FIREWIRE && FIREWIRE
+
+config SND_FIREWIRE_ISIGHT
+	tristate "Apple iSight microphone"
+	select SND_PCM
+	help
+	  Say Y here to include support for the microphone in the
+	  FireWire version of Apple's iSight web camera.
+
+	  There are actually two microphones built into the iSight,
+	  front and rear.  The signals of both microphones are provided
+	  by the driver as left (=front) and right (=rear) audio channel.
+	  Userland software could compute a monaural signal from these.
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called snd-firewire-isight.
+
+endif # SND_FIREWIRE
Index: b/sound/firewire/Makefile
===================================================================
--- /dev/null
+++ b/sound/firewire/Makefile
@@ -0,0 +1,3 @@
+snd-firewire-isight-objs := isight.o
+
+obj-$(CONFIG_SND_FIREWIRE_ISIGHT) += snd-firewire-isight.o
Index: b/sound/firewire/isight.c
===================================================================
--- /dev/null
+++ b/sound/firewire/isight.c
@@ -0,0 +1,355 @@
+/*
+ * snd-firewire-isight, driver for the microphones in the IEEE 1394
+ *                      (FireWire) version of Apple iSight webcams
+ *
+ * Copyright 2011 Stefan Richter <stefanr@s5r6.in-berlin.de>
+ */
+
+/*
+ * The external FireWire-attached Apple iSight camera contains
+ *   - a video unit which can be used by any IIDC compliant software, notably
+ *     libdc1394 based software,
+ *   - an audio unit that sends PCM data from two microphones (front and rear),
+ *   - an iris unit that sends shutter state notifications and doubles as a
+ *     login for exclusive control of camera and audio units,
+ *   - and a factory unit for manufacturer use.
+ * This driver accesses the audio unit only and does not interfere with usage
+ * of any of the other units.
+ *
+ * Hardware programming documentation:
+ * http://developer.apple.com/legacy/mac/library/documentation/Hardware/Conceptual/iSightProgGuide/iSightProgGuide.pdf
+ *
+ * A driver with the same function but implemented on top of the obsolete
+ * ieee1394 kernel subsystem exists: liSight (c) Andrea Guzzo 2006,
+ * http://lisight.sourceforge.net/.
+ */
+
+#include <linux/device.h>
+#include <linux/errno.h>
+#include <linux/firewire.h>
+#include <linux/firewire-constants.h>
+#include <linux/init.h>
+#include <linux/kernel.h>
+#include <linux/mod_devicetable.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/slab.h>
+#include <linux/string.h>
+#include <linux/types.h>
+
+#include <asm/byteorder.h>
+#include <asm/system.h>
+
+#include <sound/control.h>
+#include <sound/core.h>
+#include <sound/initval.h>
+#include <sound/pcm.h>
+
+#define APPLE_OUI			0x000a27
+#define APPLE_ISIGHT_AUDIO_UNIT		0x000010
+
+#define REG_AUDIO_ENABLE		0x000
+#define REG_DEFAULT_AUDIO_GAIN		0x204
+#define REG_GAIN_RAW_START		0x210
+#define REG_GAIN_RAW_END		0x214
+#define REG_GAIN_DECIBELS_START		0x218
+#define REG_GAIN_DECIBELS_END		0x21c
+#define REG_SAMPLE_RATE_INQUIRY		0x280
+#define REG_ISOCH_TX_CONFIG		0x300
+#define REG_SAMPLE_RATE			0x400
+#define REG_GAIN			0x500
+#define REG_MUTE			0x504
+
+#define VAL_AUDIO_ENABLE		cpu_to_be32(0x80000000)
+#define VAL_AUDIO_DISABLE		cpu_to_be32(0x00000000)
+#define VAL_TX_CONFIG(channel, speed)	cpu_to_be32((channel) + ((speed) << 16))
+#define VAL_SAMPLE_RATE_48K		cpu_to_be32(0x80000000)
+
+#define NO_CHANNEL			(-1)
+
+struct isight_mic {
+	struct snd_card	*snd_card;
+
+	struct fw_unit	*unit;
+	u64		registers_base;
+	struct mutex	allocation_mutex;
+	int		channel, channel_allocation;
+
+	__be32		transaction_buffer[2];
+};
+
+static int reg_access(struct isight_mic *im, int offset, __be32 *reg, int tcode)
+{
+	struct fw_device *fwd = fw_parent_device(im->unit);
+	int rcode, generation = fwd->generation;
+
+	smp_rmb(); /* Node_id must not be older than generation. */
+
+	rcode = fw_run_transaction(fwd->card, tcode, fwd->node_id, generation,
+			fwd->max_speed, im->registers_base + offset, reg, 4);
+	switch (rcode) {
+	case RCODE_COMPLETE:
+		return 0;
+	case RCODE_CONFLICT_ERROR:
+		/* A different node is logged into the iris unit. */
+		return -EACCES;
+	default:
+		return -EIO;
+	}
+}
+
+static int reg_read(struct isight_mic *im, int offset, __be32 *reg)
+{
+	return reg_access(im, offset, reg, TCODE_READ_QUADLET_REQUEST);
+}
+
+static int reg_write(struct isight_mic *im, int offset, __be32 *reg)
+{
+	return reg_access(im, offset, reg, TCODE_WRITE_QUADLET_REQUEST);
+}
+
+static int pcm_open(struct snd_pcm_substream *ss)
+{
+	/* IMPLEMENT ME - start isochronous reception */
+	return 0;
+}
+
+static int pcm_close(struct snd_pcm_substream *ss)
+{
+	/* IMPLEMENT ME - shut down isochronous reception */
+	return 0;
+}
+
+static int pcm_hw_params(struct snd_pcm_substream *ss,
+			 struct snd_pcm_hw_params *hwp)
+{
+	/* IMPLEMENT ME */
+	return 0;
+}
+
+static int pcm_hw_free(struct snd_pcm_substream *ss)
+{
+	/* IMPLEMENT ME */
+	return 0;
+}
+
+static int pcm_prepare(struct snd_pcm_substream *ss)
+{
+	/* IMPLEMENT ME */
+	return 0;
+}
+
+static int pcm_trigger(struct snd_pcm_substream *ss, int cmd)
+{
+	/* IMPLEMENT ME */
+	return 0;
+}
+
+static snd_pcm_uframes_t pcm_pointer(struct snd_pcm_substream *ss)
+{
+	/* IMPLEMENT ME */
+	return 0;
+}
+
+static struct snd_pcm_ops im_pcm_ops = {
+	.open		= pcm_open,
+	.close		= pcm_close,
+	.ioctl		= snd_pcm_lib_ioctl,
+	.hw_params	= pcm_hw_params,
+	.hw_free	= pcm_hw_free,
+	.prepare	= pcm_prepare,
+	.trigger	= pcm_trigger,
+	.pointer	= pcm_pointer,
+	.page		= snd_pcm_lib_get_vmalloc_page,
+};
+
+static int volume_info(struct snd_kcontrol *kc, struct snd_ctl_elem_info *ei)
+{
+	struct isight_mic *im = snd_kcontrol_chip(kc);
+	__be32 min_gain, max_gain;
+	int ret;
+
+	ret = reg_read(im, REG_GAIN_RAW_START, &min_gain);
+	if (ret < 0)
+		return ret;
+
+	ret = reg_read(im, REG_GAIN_RAW_END, &max_gain);
+	if (ret < 0)
+		return ret;
+
+	ei->type  = SNDRV_CTL_ELEM_TYPE_INTEGER;
+	ei->count = 1;
+	ei->value.integer.min	= be32_to_cpu(min_gain);
+	ei->value.integer.max	= be32_to_cpu(max_gain);
+	ei->value.integer.step	= 1;
+
+	return ret;
+}
+
+static int volume_get(struct snd_kcontrol *kc, struct snd_ctl_elem_value *ev)
+{
+	struct isight_mic *im = snd_kcontrol_chip(kc);
+	__be32 gain;
+	int ret;
+
+	ret = reg_read(im, REG_GAIN, &gain);
+	if (ret == 0)
+		ev->value.integer.value[0] = be32_to_cpu(gain);
+
+	return ret;
+}
+
+static int volume_put(struct snd_kcontrol *kc, struct snd_ctl_elem_value *ev)
+{
+	struct isight_mic *im = snd_kcontrol_chip(kc);
+	__be32 gain = cpu_to_be32(ev->value.integer.value[0]);
+
+	return reg_write(im, REG_GAIN, &gain);
+}
+
+static struct snd_kcontrol_new im_volume __devinitdata = {
+	.iface	= SNDRV_CTL_ELEM_IFACE_MIXER,
+	.name	= "Capture Volume",
+	.info	= volume_info,
+	.get	= volume_get,
+	.put	= volume_put,
+};
+
+static u64 __devinit get_registers_base(struct fw_unit *unit)
+{
+	struct fw_csr_iterator ci;
+	int key, value;
+
+	fw_csr_iterator_init(&ci, unit->directory);
+	while (fw_csr_iterator_next(&ci, &key, &value))
+		if (key == CSR_OFFSET)
+			return CSR_REGISTER_BASE + value * 4;
+	return 0;
+}
+
+static int __devinit im_probe(struct device *dev)
+{
+	struct fw_unit *unit = fw_unit(dev);
+	struct fw_device *fwd = fw_parent_device(unit);
+	struct snd_card *sc;
+	struct snd_pcm *pcm;
+	struct isight_mic *im;
+	int ret;
+
+	ret = snd_card_create(SNDRV_DEFAULT_IDX1, SNDRV_DEFAULT_STR1,
+			      THIS_MODULE, sizeof(*im), &sc);
+	if (ret < 0)
+		return ret;
+
+	im			= sc->private_data;
+	im->snd_card		= sc;
+	im->unit		= unit;
+	im->registers_base	= get_registers_base(unit);
+	mutex_init(&im->allocation_mutex);
+	im->channel		= NO_CHANNEL;
+	im->channel_allocation	= NO_CHANNEL;
+	dev_set_drvdata(dev, im);
+
+	ret = snd_pcm_new(sc, "iSight", 0, 0, 1, &pcm);
+	if (ret < 0)
+		goto fail;
+
+	ret = snd_ctl_add(sc, snd_ctl_new1(&im_volume, im));
+	if (ret < 0)
+		goto fail;
+
+	snd_card_set_dev(sc, dev);
+	snd_pcm_set_ops(pcm, SNDRV_PCM_STREAM_CAPTURE, &im_pcm_ops);
+
+	snprintf(sc->longname, sizeof(sc->longname), "iSight %08x%08x",
+		 fwd->config_rom[3], fwd->config_rom[4]);
+	strlcpy(sc->shortname,	dev_name(&fwd->device),	sizeof(sc->shortname));
+	strlcpy(sc->driver,	"iSight",		sizeof(sc->driver));
+	strlcpy(sc->mixername,	sc->longname,		sizeof(sc->mixername));
+	strlcpy(pcm->name,	sc->longname,		sizeof(pcm->name));
+
+	ret = snd_card_register(sc);
+	if (ret < 0)
+		goto fail;
+
+	return 0;
+ fail:
+	snd_card_free(sc);
+
+	return ret;
+}
+
+static int __devexit im_remove(struct device *dev)
+{
+	struct isight_mic *im = dev_get_drvdata(dev);
+
+	snd_card_disconnect(im->snd_card);
+	snd_card_free_when_closed(im->snd_card);
+
+	return 0;
+}
+
+static void im_update(struct fw_unit *unit)
+{
+	struct fw_device *fwd = fw_parent_device(unit);
+	struct isight_mic *im = dev_get_drvdata(&unit->device);
+	int channel, bandwidth;
+	u64 channels_mask;
+
+	mutex_lock(&im->allocation_mutex);
+
+	if (im->channel_allocation != NO_CHANNEL) {
+		channels_mask = 1ULL << im->channel_allocation;
+		bandwidth = 0;
+
+		fw_iso_resource_manage(fwd->card, fwd->generation,
+				       channels_mask, &channel, &bandwidth,
+				       true, im->transaction_buffer);
+		if (channel < 0 && channel != -EAGAIN) {
+			dev_err(&unit->device, "resource reallocation failed\n");
+			im->channel_allocation = NO_CHANNEL;
+		}
+	}
+
+	mutex_unlock(&im->allocation_mutex);
+}
+
+static const struct ieee1394_device_id im_id_table[] = {
+	{
+		.match_flags  = IEEE1394_MATCH_SPECIFIER_ID |
+				IEEE1394_MATCH_VERSION,
+		.specifier_id = APPLE_OUI,
+		.version      = APPLE_ISIGHT_AUDIO_UNIT,
+	},
+	{ }
+};
+
+static struct fw_driver im_driver = {
+	.driver   = {
+		.owner  = THIS_MODULE,
+		.name   = KBUILD_MODNAME,
+		.bus    = &fw_bus_type,
+		.probe  = im_probe,
+		.remove = im_remove,
+	},
+	.update   = im_update,
+	.id_table = im_id_table,
+};
+
+MODULE_AUTHOR("Stefan Richter <stefanr@s5r6.in-berlin.de>");
+MODULE_DESCRIPTION("FireWire iSight microphones driver");
+MODULE_LICENSE("GPL");
+MODULE_DEVICE_TABLE(ieee1394, im_id_table);
+
+static int __init im_init(void)
+{
+	return driver_register(&im_driver.driver);
+}
+
+static void __exit im_exit(void)
+{
+	driver_unregister(&im_driver.driver);
+}
+
+module_init(im_init);
+module_exit(im_exit);


-- 
Stefan Richter
-=====-==-== ---= ---=-
http://arcgraph.de/sr/



