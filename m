Date: Fri, 21 Mar 2008 15:50:17 +0100
From: Philippe De Muyter <phdm@localhost>
Subject: Re: agere fw323 + GOF repeaters regression
Message-ID: <20080321145017.GB14710@frolo.macqel>
References: <20080310111133.GA8401@netgate.macqel>
	<20080310113241.GA9998@netgate.macqel>
	<20080310115231.GA10136@netgate.macqel>
	<1205156284.6030.63.camel@spiff>
	<20080310144654.GA11316@netgate.macqel>
	<47D57BD6.9090507@s5r6.in-berlin.de>
	<47D64DB4.4020808@s5r6.in-berlin.de>
	<20080314235829.GA8338@frolo.macqel>
	<20080317184431.GA19110@frolo.macqel>
	<20080321144446.GA14710@frolo.macqel>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="OBd5C1Lgu00Gd/Tn"
Content-Disposition: inline
In-Reply-To: <20080321144446.GA14710@frolo.macqel>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--OBd5C1Lgu00Gd/Tn
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Mar 21, 2008 at 03:44:46PM +0100, Philippe De Muyter wrote:
[...]
> I added some debug to both drivers

My debug patch attachment was empty.  I resend it here.

Philippe

--OBd5C1Lgu00Gd/Tn
Content-Type: text/x-patch; charset=us-ascii
Content-Disposition: attachment; filename="ohci1394.h.patch"

--- drivers/ieee1394/ohci1394.hbk	2008-01-24 23:58:37.000000000 +0100
+++ drivers/ieee1394/ohci1394.h	2008-03-21 09:55:10.000000000 +0100
@@ -237,13 +237,36 @@
 /*
  * Register read and write helper functions.
  */
+static const char *ohci_register_name(int offset);
 static inline void reg_write(const struct ti_ohci *ohci, int offset, u32 data)
 {
+	static int prev_offset;
+	static u32 prev_data;
+	static int prev_count;
+
+	if (prev_count)
+		{
+		if (offset == prev_offset && data == prev_data)
+			{
+			prev_count += 1;
+			return;
+			}
+		if (--prev_count)
+			printk("ohci1394 : previous reg_write repeated %d times\n", prev_count);
+		prev_count = 0;
+		}
+	printk("ohci1394 : reg_write(%s, %x)\n", ohci_register_name(offset), data);
+	prev_offset = offset;
+	prev_data = data;
+	prev_count += 1;
         writel(data, ohci->registers + offset);
 }
 
 static inline u32 reg_read(const struct ti_ohci *ohci, int offset)
 {
+#if 0
+	mdelay(500); /* phdm */
+#endif
         return readl(ohci->registers + offset);
 }
 
@@ -359,6 +382,106 @@
 #define OHCI1394_IsoRcvCommandPtr             0x40C
 #define OHCI1394_IsoRcvContextMatch           0x410
 
+static const char *ohci_register_name(int offset)
+	{
+	static char buf[9];
+
+	switch (offset)
+		{
+		case OHCI1394_Version : return "Version";
+		case OHCI1394_GUID_ROM : return "GUID_ROM";
+		case OHCI1394_ATRetries : return "ATRetries";
+		case OHCI1394_CSRData : return "CSRData";
+		case OHCI1394_CSRCompareData : return "CSRCompareData";
+		case OHCI1394_CSRControl : return "CSRControl";
+		case OHCI1394_ConfigROMhdr : return "ConfigROMhdr";
+		case OHCI1394_BusID : return "BusID";
+		case OHCI1394_BusOptions : return "BusOptions";
+		case OHCI1394_GUIDHi : return "GUIDHi";
+		case OHCI1394_GUIDLo : return "GUIDLo";
+		case OHCI1394_ConfigROMmap : return "ConfigROMmap";
+		case OHCI1394_PostedWriteAddressLo : return "PostedWriteAddressLo";
+		case OHCI1394_PostedWriteAddressHi : return "PostedWriteAddressHi";
+		case OHCI1394_VendorID : return "VendorID";
+		case OHCI1394_HCControlSet : return "HCControlSet";
+		case OHCI1394_HCControlClear : return "HCControlClear";
+		case OHCI1394_SelfIDBuffer : return "SelfIDBuffer";
+		case OHCI1394_SelfIDCount : return "SelfIDCount";
+		case OHCI1394_IRMultiChanMaskHiSet : return "IRMultiChanMaskHiSet";
+		case OHCI1394_IRMultiChanMaskHiClear : return "IRMultiChanMaskHiClear";
+		case OHCI1394_IRMultiChanMaskLoSet : return "IRMultiChanMaskLoSet";
+		case OHCI1394_IRMultiChanMaskLoClear : return "IRMultiChanMaskLoClear";
+		case OHCI1394_IntEventSet : return "IntEventSet";
+		case OHCI1394_IntEventClear : return "IntEventClear";
+		case OHCI1394_IntMaskSet : return "IntMaskSet";
+		case OHCI1394_IntMaskClear : return "IntMaskClear";
+		case OHCI1394_IsoXmitIntEventSet : return "IsoXmitIntEventSet";
+		case OHCI1394_IsoXmitIntEventClear : return "IsoXmitIntEventClear";
+		case OHCI1394_IsoXmitIntMaskSet : return "IsoXmitIntMaskSet";
+		case OHCI1394_IsoXmitIntMaskClear : return "IsoXmitIntMaskClear";
+		case OHCI1394_IsoRecvIntEventSet : return "IsoRecvIntEventSet";
+		case OHCI1394_IsoRecvIntEventClear : return "IsoRecvIntEventClear";
+		case OHCI1394_IsoRecvIntMaskSet : return "IsoRecvIntMaskSet";
+		case OHCI1394_IsoRecvIntMaskClear : return "IsoRecvIntMaskClear";
+		case OHCI1394_InitialBandwidthAvailable : return "InitialBandwidthAvailable";
+		case OHCI1394_InitialChannelsAvailableHi : return "InitialChannelsAvailableHi";
+		case OHCI1394_InitialChannelsAvailableLo : return "InitialChannelsAvailableLo";
+		case OHCI1394_FairnessControl : return "FairnessControl";
+		case OHCI1394_LinkControlSet : return "LinkControlSet";
+		case OHCI1394_LinkControlClear : return "LinkControlClear";
+		case OHCI1394_NodeID : return "NodeID";
+		case OHCI1394_PhyControl : return "PhyControl";
+		case OHCI1394_IsochronousCycleTimer : return "IsochronousCycleTimer";
+		case OHCI1394_AsReqFilterHiSet : return "AsReqFilterHiSet";
+		case OHCI1394_AsReqFilterHiClear : return "AsReqFilterHiClear";
+		case OHCI1394_AsReqFilterLoSet : return "AsReqFilterLoSet";
+		case OHCI1394_AsReqFilterLoClear : return "AsReqFilterLoClear";
+		case OHCI1394_PhyReqFilterHiSet : return "PhyReqFilterHiSet";
+		case OHCI1394_PhyReqFilterHiClear : return "PhyReqFilterHiClear";
+		case OHCI1394_PhyReqFilterLoSet : return "PhyReqFilterLoSet";
+		case OHCI1394_PhyReqFilterLoClear : return "PhyReqFilterLoClear";
+		case OHCI1394_PhyUpperBound : return "PhyUpperBound";
+
+		case OHCI1394_AsReqTrContextControlSet : return "AsReqTrContextControlSet";
+		case OHCI1394_AsReqTrContextControlClear : return "AsReqTrContextControlClear";
+		case OHCI1394_AsReqTrCommandPtr : return "AsReqTrCommandPtr";
+
+		case OHCI1394_AsRspTrContextControlSet : return "AsRspTrContextControlSet";
+		case OHCI1394_AsRspTrContextControlClear : return "AsRspTrContextControlClear";
+		case OHCI1394_AsRspTrCommandPtr : return "AsRspTrCommandPtr";
+
+		case OHCI1394_AsReqRcvContextControlSet : return "AsReqRcvContextControlSet";
+		case OHCI1394_AsReqRcvContextControlClear : return "AsReqRcvContextControlClear";
+		case OHCI1394_AsReqRcvCommandPtr : return "AsReqRcvCommandPtr";
+
+		case OHCI1394_AsRspRcvContextControlSet : return "AsRspRcvContextControlSet";
+		case OHCI1394_AsRspRcvContextControlClear : return "AsRspRcvContextControlClear";
+		case OHCI1394_AsRspRcvCommandPtr : return "AsRspRcvCommandPtr";
+
+	/* Isochronous transmit registers */
+	/* Add (16 * n) for context n */
+		case OHCI1394_IsoXmitContextBase : return "IsoXmitContextBase";
+#if 0
+		case OHCI1394_IsoXmitContextControlSet : return "IsoXmitContextControlSet";
+		case OHCI1394_IsoXmitContextControlClear : return "IsoXmitContextControlClear";
+		case OHCI1394_IsoXmitCommandPtr : return "IsoXmitCommandPtr";
+#endif
+
+	/* Isochronous receive registers */
+	/* Add (32 * n) for context n */
+		case OHCI1394_IsoRcvContextBase : return "IsoRcvContextBase";
+#if 0
+		case OHCI1394_IsoRcvContextControlSet : return "IsoRcvContextControlSet";
+		case OHCI1394_IsoRcvContextControlClear : return "IsoRcvContextControlClear";
+		case OHCI1394_IsoRcvCommandPtr : return "IsoRcvCommandPtr";
+		case OHCI1394_IsoRcvContextMatch : return "IsoRcvContextMatch";
+#endif
+		default :
+			sprintf(buf, "%x", offset);
+			return buf;
+		}
+	}
+
 /* Interrupts Mask/Events */
 
 #define OHCI1394_reqTxComplete           0x00000001

--OBd5C1Lgu00Gd/Tn--



