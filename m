Date: Thu, 18 Jun 2015 22:44:37 +0200
From: Andreas Mohr <andim2@users.sourceforge.net>
Subject: Re: [RFC] ohci: ALi M5271 hotfix
Message-ID: <20150618204437.GA1312@rhlx01.hs-esslingen.de>
References: <20150617072535.GA30533@rhlx01.hs-esslingen.de>
	<20150618150936.0f8680b0@kant>
	<20150618165048.GA10079@rhlx01.hs-esslingen.de>
	<20150618215331.0d23e67d@kant>
MIME-Version: 1.0
In-Reply-To: <20150618215331.0d23e67d@kant>
Reply-To: andi@lisas.de
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Andreas Mohr <andim2@users.sourceforge.net>, linux1394-devel@lists.sourceforge.net, Andreas Mohr <andi@lisas.de>

Hi,

On Thu, Jun 18, 2015 at 09:53:31PM +0200, Stefan Richter wrote:
> On Jun 18 Andreas Mohr wrote:
> > On Thu, Jun 18, 2015 at 03:09:36PM +0200, Stefan Richter wrote:
> > > Does your ALi card advertise itself as OHCI 1.0 or OHCI 1.1 compliant?
> > > I need to check my own card.
> [...]
> > lspci:
> > 
> > 00:0b.4 FireWire (IEEE 1394): ULi Electronics Inc. M5253 P1394 OHCI 1.1 Controller (prog-if 10 [OHCI
> 
> What about firewire-ohci's initialization message in dmesg, i.e. the one
> which comes from the OHCI1394_Version register content?

Ah, yeah, sorry.

[27615.486886] firewire_ohci 0000:00:0b.4: enter ohci_enable
[27615.660053] firewire_ohci 0000:00:0b.4: configure_1394a_enhancements enter
[27615.660065] firewire_ohci 0000:00:0b.4: 1394a enhancements software config not desired - skipping.
[27615.660090] firewire_ohci 0000:00:0b.4: config rom:
               BusOptions: link_spd:2 generation:2 max_ROM:2 max_rec:2048
               cyc_clk_acc:0 pmc:0 bmc:1 isc:1 cmc:1 irmc:1
[27615.660122] firewire_ohci 0000:00:0b.4: added OHCI v1.10 device as card 4, 4 IR + 8 IT contexts, features 0xf01 (quirks 0x189), physUB
[27615.660149] firewire_ohci 0000:00:0b.4: IRQ IntEventSet 04020000
[27615.660156] firewire_ohci 0000:00:0b.4: IRQ 00020010 AR_req busReset
[27615.660166] firewire_ohci 0000:00:0b.4: AR evt_bus_reset, generation 1
[27615.660171] firewire_ohci 0000:00:0b.4: IRQ IntEventSet 04038000
[27615.660176] firewire_ohci 0000:00:0b.4: IRQ 00030000 selfID busReset
[27615.660187] firewire_ohci 0000:00:0b.4: bus_reset_work enter
[27615.660194] firewire_ohci 0000:00:0b.4: ohci_regs_dump() [busReset enter]
[27615.660201] firewire_ohci 0000:00:0b.4: ATRetries: 0000082f
[27615.660208] firewire_ohci 0000:00:0b.4: BusOptions: f000a222
[27615.660214] firewire_ohci 0000:00:0b.4: HCControlClear: 000e0000
[27615.660218] firewire_ohci 0000:00:0b.4: SelfIDBuffer: 05a0b800
[27615.660225] firewire_ohci 0000:00:0b.4: SelfIDCount: 0001000c
[27615.660231] firewire_ohci 0000:00:0b.4: IntEventSet: 04538000
[27615.660238] firewire_ohci 0000:00:0b.4: IntMaskSet: 838701f3
[27615.660242] firewire_ohci 0000:00:0b.4: AsReqFilterHiSet: 80000000
[27615.660248] firewire_ohci 0000:00:0b.4: InitialBandwidthAvailable: 00001333
[27615.660255] firewire_ohci 0000:00:0b.4: InitialChannelsAvailableHi: fffffffe
[27615.660262] firewire_ohci 0000:00:0b.4: InitialChannelsAvailableLo: ffffffff
[27615.660269] firewire_ohci 0000:00:0b.4: InitialChannelsAvailableLo: ffffffff
[27615.660273] firewire_ohci 0000:00:0b.4: FairnessControl: 00000000
[27615.660279] firewire_ohci 0000:00:0b.4: LinkControlSet: 00300600
[27615.660286] firewire_ohci 0000:00:0b.4: NodeID: c800ffc0
[27615.660292] firewire_ohci 0000:00:0b.4: IsochronousCycleTimer: 00002a9c
[27615.660306] firewire_ohci 0000:00:0b.4: write OHCI1394_IntEventClear 00010000
[27615.660311] firewire_ohci 0000:00:0b.4: IntEventSet now: 04528000
[27615.660319] firewire_ohci 0000:00:0b.4: IRQ IntEventSet 04528000
[27615.660324] firewire_ohci 0000:00:0b.4: IRQ 00020000 busReset
[27615.660329] firewire_ohci 0000:00:0b.4: 1 selfIDs, generation 1, local node ID ffc0
[27615.660338] firewire_ohci 0000:00:0b.4: selfID 0: 807f8c52, phy 0 [--.] S400 gc=63 -3W Lci
[27615.660363] firewire_ohci 0000:00:0b.4: busReset handling end (to be continued)
[27615.660370] firewire_ohci 0000:00:0b.4: ohci_regs_dump() [busReset end]
[27615.660376] firewire_ohci 0000:00:0b.4: ATRetries: 0000082f
[27615.660380] firewire_ohci 0000:00:0b.4: BusOptions: f000a222
[27615.660387] firewire_ohci 0000:00:0b.4: HCControlClear: 000e0000
[27615.660393] firewire_ohci 0000:00:0b.4: SelfIDBuffer: 05a0b800
[27615.660400] firewire_ohci 0000:00:0b.4: SelfIDCount: 0001000c
[27615.660404] firewire_ohci 0000:00:0b.4: IntEventSet: 04528000
[27615.660410] firewire_ohci 0000:00:0b.4: IntMaskSet: 838701f3
[27615.660416] firewire_ohci 0000:00:0b.4: AsReqFilterHiSet: 80000000
[27615.660423] firewire_ohci 0000:00:0b.4: InitialBandwidthAvailable: 00001333
[27615.660427] firewire_ohci 0000:00:0b.4: InitialChannelsAvailableHi: fffffffe
[27615.660434] firewire_ohci 0000:00:0b.4: InitialChannelsAvailableLo: ffffffff
[27615.660440] firewire_ohci 0000:00:0b.4: InitialChannelsAvailableLo: ffffffff
[27615.660447] firewire_ohci 0000:00:0b.4: FairnessControl: 00000000
[27615.660451] firewire_ohci 0000:00:0b.4: LinkControlSet: 00300600
[27615.660457] firewire_ohci 0000:00:0b.4: NodeID: c800ffc0
[27615.660463] firewire_ohci 0000:00:0b.4: IsochronousCycleTimer: 0000430e
[27615.660467] firewire_ohci 0000:00:0b.4: bus_reset_work enter
[27615.660473] firewire_ohci 0000:00:0b.4: ohci_regs_dump() [busReset enter]
[27615.660479] firewire_ohci 0000:00:0b.4: ATRetries: 0000082f
[27615.660485] firewire_ohci 0000:00:0b.4: BusOptions: f000a222
[27615.660489] firewire_ohci 0000:00:0b.4: HCControlClear: 000e0000
[27615.660496] firewire_ohci 0000:00:0b.4: SelfIDBuffer: 05a0b800
[27615.660502] firewire_ohci 0000:00:0b.4: SelfIDCount: 0001000c
[27615.660509] firewire_ohci 0000:00:0b.4: IntEventSet: 04528000
[27615.660512] firewire_ohci 0000:00:0b.4: IntMaskSet: 838701f3
[27615.660519] firewire_ohci 0000:00:0b.4: AsReqFilterHiSet: 80000000
[27615.660525] firewire_ohci 0000:00:0b.4: InitialBandwidthAvailable: 00001333
[27615.660529] firewire_ohci 0000:00:0b.4: InitialChannelsAvailableHi: fffffffe
[27615.660536] firewire_ohci 0000:00:0b.4: InitialChannelsAvailableLo: ffffffff
[27615.660542] firewire_ohci 0000:00:0b.4: InitialChannelsAvailableLo: ffffffff
[27615.660549] firewire_ohci 0000:00:0b.4: FairnessControl: 00000000
[27615.660553] firewire_ohci 0000:00:0b.4: LinkControlSet: 00300600
[27615.660559] firewire_ohci 0000:00:0b.4: NodeID: c800ffc0
[27615.660566] firewire_ohci 0000:00:0b.4: IsochronousCycleTimer: 000050de
[27615.660577] firewire_ohci 0000:00:0b.4: clearing busReset IRQ flag
[27615.660580] firewire_ohci 0000:00:0b.4: write OHCI1394_IntEventClear 00020000
[27615.660585] firewire_ohci 0000:00:0b.4: IntEventSet now: 04508000
[27615.660592] firewire_ohci 0000:00:0b.4: 1 selfIDs, generation 1, local node ID ffc0
[27615.660597] firewire_ohci 0000:00:0b.4: selfID 0: 807f8c52, phy 0 [--.] S400 gc=63 -3W Lci
[27615.660607] firewire_ohci 0000:00:0b.4: busReset handling end (success)
[27615.660611] firewire_ohci 0000:00:0b.4: ohci_regs_dump() [busReset end]
[27615.660615] firewire_ohci 0000:00:0b.4: ATRetries: 0000082f
[27615.660618] firewire_ohci 0000:00:0b.4: BusOptions: f000a222
[27615.660622] firewire_ohci 0000:00:0b.4: HCControlClear: 000e0000
[27615.660626] firewire_ohci 0000:00:0b.4: SelfIDBuffer: 05a0b800
[27615.660630] firewire_ohci 0000:00:0b.4: SelfIDCount: 0001000c
[27615.660634] firewire_ohci 0000:00:0b.4: IntEventSet: 04508000
[27615.660638] firewire_ohci 0000:00:0b.4: IntMaskSet: 838701f3
[27615.660642] firewire_ohci 0000:00:0b.4: AsReqFilterHiSet: 80000000
[27615.660645] firewire_ohci 0000:00:0b.4: InitialBandwidthAvailable: 00001333
[27615.660650] firewire_ohci 0000:00:0b.4: InitialChannelsAvailableHi: fffffffe
[27615.660654] firewire_ohci 0000:00:0b.4: InitialChannelsAvailableLo: ffffffff
[27615.660658] firewire_ohci 0000:00:0b.4: InitialChannelsAvailableLo: ffffffff
[27615.660661] firewire_ohci 0000:00:0b.4: FairnessControl: 00000000
[27615.660665] firewire_ohci 0000:00:0b.4: LinkControlSet: 00300600
[27615.660669] firewire_ohci 0000:00:0b.4: NodeID: c800ffc0
[27615.660673] firewire_ohci 0000:00:0b.4: IsochronousCycleTimer: 00005b6c
[27615.660679] firewire_ohci 0000:00:0b.4: busReset stats [busReset_state_completion (success)]: duration 48, phase_state 3, num_attempt_continue 1, num_attempt_extra_busReset 0
[27616.160340] firewire_core 0000:00:0b.4: rediscovered device fw0


BTW, this is my current fully enhanced and very unfinished/unsorted version (vs. 4.1-rc5):


--- ohci.c.master	2015-06-17 08:31:07.000000000 +0200
+++ ohci.c.current	2015-06-18 22:35:27.000000000 +0200
@@ -17,6 +17,33 @@
  * along with this program; if not, write to the Free Software Foundation,
  * Inc., 59 Temple Place - Suite 330, Boston, MA 02111-1307, USA.
  */
+/* @REF_DRV_IEEE1394: old "other" driver, removed directly after v2.6.36
+ * (66fa12c571d35 "ieee1394: remove the old IEEE 1394 driver stack")
+ *
+ * DIRE WARNING:
+ * Certain parts e.g. during init or interrupt handling time
+ * are known to be VERY PECULIAR
+ * (proper processing order / state handling requirements).
+ * See especially important init order table
+ * 1.2 clause 5.7.3 "LPS and linkEnable assertion".
+ * Thus, we ought to strive very hard
+ * to follow official specs to the letter,
+ * since the productive(?) combination
+ * of *both* driver *and* hardware writers
+ * is *required* (and thus thought) to be doing so.
+ * Also, try to implement handling via checks
+ * which achieve a properly fully handshaked
+ * communication protocol (request/reply/ACK, state tracking etc.)
+ * rather than adding awfully unspecific
+ * "let's wait a while, perhaps the device will then be ready" delays
+ * (which are scheduling-dependent even, to add insult to injury).
+ * The other way lies madness
+ * (e.g. amassing more and more "quirks"
+ * of various hardware types
+ * since they are "thought" to be violating things
+ * where in reality
+ * the driver sometimes turns out be too imprecise.....).
+ */
 
 #include <linux/bitops.h>
 #include <linux/bug.h>
@@ -54,6 +81,7 @@
 #include "core.h"
 #include "ohci.h"
 
+#define ohci_debug(ohci, f, args...)	dev_notice(ohci->card.device, f, ##args)
 #define ohci_info(ohci, f, args...)	dev_info(ohci->card.device, f, ##args)
 #define ohci_notice(ohci, f, args...)	dev_notice(ohci->card.device, f, ##args)
 #define ohci_err(ohci, f, args...)	dev_err(ohci->card.device, f, ##args)
@@ -188,14 +216,52 @@
 
 #define CONFIG_ROM_SIZE 1024
 
+/*
+ * NOTE: these structs are properly sub layered
+ * to have their own sub scopes with their own lifetime
+ * (construct...destruct)!
+ */
+struct busReset_stats
+{
+	struct busReset_current {
+		#define BUSRESET_MAX_EVENTS 10000
+		/*
+		 * Tracks length of current busReset processing
+		 * (count of busReset IRQ events):
+		 */
+		unsigned int busReset_period_duration_count;
+
+		enum busReset_phase_state {
+			phase_state_busReset_none = 0,
+			phase_state_busReset_started = 1,
+			phase_state_selfIDComplete_ack = 2,
+			phase_state_busReset_ack = 3
+		} phase_state;
+	} br_current;
+
+	/*
+	 * Tracks the number of attempts
+	 * to continue getting the current busReset processing
+	 * to successfully finish:
+	 */
+	unsigned int num_attempt_continue;
+	/*
+	 * Tracks the number of manual additional busReset attempts
+	 * since initiation of current busReset request
+	 */
+	unsigned int num_attempt_extra_busReset;
+};
+
 struct fw_ohci {
 	struct fw_card card;
 
 	__iomem char *registers;
+	struct busReset_stats br_stats;
 	int node_id;
 	int generation;
 	int request_generation;	/* for timestamping incoming requests */
-	unsigned quirks;
+	unsigned quirks; /* records hardware-specific quirks */
+	unsigned cfg; /* collection of activation bits for cleanly separate per-feature driver config mechanisms. May also be requested depending on which quirks we encounter. */
 	unsigned int pri_req_max;
 	u32 bus_time;
 	bool bus_time_running;
@@ -256,10 +322,10 @@
 #define IR_CONTEXT_MULTI_CHANNEL_MODE	0x10000000
 #define IR_CONTEXT_DUAL_BUFFER_MODE	0x08000000
 
-#define CONTEXT_RUN	0x8000
-#define CONTEXT_WAKE	0x1000
-#define CONTEXT_DEAD	0x0800
-#define CONTEXT_ACTIVE	0x0400
+#define CONTEXT_RUN	0x8000 /* ContextControl.run */
+#define CONTEXT_WAKE	0x1000 /* ContextControl.wake */
+#define CONTEXT_DEAD	0x0800 /* ContextControl.dead */
+#define CONTEXT_ACTIVE	0x0400 /* ContextControl.active */
 
 #define OHCI1394_MAX_AT_REQ_RETRIES	0xf
 #define OHCI1394_MAX_AT_RESP_RETRIES	0x2
@@ -284,6 +350,37 @@
 #define PCI_REV_ID_VIA_VT6306		0x46
 #define PCI_DEVICE_ID_VIA_VT6315	0x3403
 
+/*
+ * Adding new quirks ought to be done
+ * in a maximally specific manner
+ * (i.e., something nearly as specific as "disable bit Y"
+ * rather than a global "disable 1394a support"),
+ * in order to achieve a nicely fine-grained
+ * configuration switch matrix
+ * to retain full control
+ * (and, most importantly,
+ * fine-grained/reliable paper trail documentation!!)
+ * over which hardware needs exactly which kind of quirk.
+ * These quirk settings are then mapped into
+ * cleanly very specific/separate
+ * per-feature areas in driver
+ * (translate user-side "quirks" input
+ * into enabling/disabling
+ * specific driver-side per-feature config settings).
+ *
+ * Note that having to set certain quirks
+ * should ideally prompt subsequent investigation
+ * on what might actually be wrong
+ * with certain behaviour of devices
+ * or insufficiently flexible/compliant implementation
+ * of certain driver handling areas.
+ */
+/*
+ * The required QUIRK_CYCLE_TIMER setting
+ * should be determined
+ * via the test_cycle_time tool
+ * (e.g. test_cycle_time_v20100125.c).
+ */
 #define QUIRK_CYCLE_TIMER		0x1
 #define QUIRK_RESET_PACKET		0x2
 #define QUIRK_BE_HEADERS		0x4
@@ -291,11 +388,27 @@
 #define QUIRK_NO_MSI			0x10
 #define QUIRK_TI_SLLZ059		0x20
 #define QUIRK_IR_WAKE			0x40
+/*
+ * Skipping BIBimageValid.Set
+ * makes certain cards work -
+ * e.g. on ALi M5271 card with PHY Agere FW802A:
+ * achieves working AT events;
+ * old ieee1394 driver reported to work -
+ * but that one in fact
+ * did NOT contain the BIBimageValid reg define even!
+ * (nice quirk confirmation).
+ */
+#define QUIRK_ROM_SKIP_SET_BIBIMAGEVALID	0x80
+#define QUIRK_BUSRESET_DETECT_LOCKUP	0x100 /* May be required for e.g. nForce2 and ALi/ULi M52xx chipsets */
+#define QUIRK_BUSRESET_MASK_IRQ_EVENT	0x200
 
 /* In case of multiple matches in ohci_quirks[], only the first one is used. */
 static const struct {
 	unsigned short vendor, device, revision, flags;
 } ohci_quirks[] = {
+	{PCI_VENDOR_ID_AL, PCI_DEVICE_ID_AL_M5271, PCI_ANY_ID,
+		QUIRK_CYCLE_TIMER | QUIRK_BUSRESET_DETECT_LOCKUP | QUIRK_ROM_SKIP_SET_BIBIMAGEVALID/* | QUIRK_BUSRESET_MASK_IRQ_EVENT */ /* | QUIRK_RESET_PACKET? */ },
+
 	{PCI_VENDOR_ID_AL, PCI_ANY_ID, PCI_ANY_ID,
 		QUIRK_CYCLE_TIMER},
 
@@ -356,6 +469,8 @@
 	", disable MSI = "		__stringify(QUIRK_NO_MSI)
 	", TI SLLZ059 erratum = "	__stringify(QUIRK_TI_SLLZ059)
 	", IR wake unreliable = "	__stringify(QUIRK_IR_WAKE)
+	", config ROM skip set BIBimageValid = "
+		__stringify(QUIRK_ROM_SKIP_SET_BIBIMAGEVALID)
 	")");
 
 #define OHCI_PARAM_DEBUG_AT_AR		1
@@ -369,15 +484,38 @@
 	", AT/AR events = "	__stringify(OHCI_PARAM_DEBUG_AT_AR)
 	", self-IDs = "		__stringify(OHCI_PARAM_DEBUG_SELFIDS)
 	", IRQs = "		__stringify(OHCI_PARAM_DEBUG_IRQS)
-	", busReset events = "	__stringify(OHCI_PARAM_DEBUG_BUSRESETS)
+	", busReset events (risky: IRQ storm LOCKUP) = "	__stringify(OHCI_PARAM_DEBUG_BUSRESETS)
 	", or a combination, or all = -1)");
 
 static bool param_remote_dma;
 module_param_named(remote_dma, param_remote_dma, bool, 0444);
 MODULE_PARM_DESC(remote_dma, "Enable unfiltered remote DMA (default = N)");
 
+#define CFG_MSI 0x0001
+#define CFG_ROM_IMAGE_SET_VALID 0x0002
+/*
+ * Enables busReset IRQ events, for the cases
+ * where either we need it or we are interested in it.
+ * Made a separate (optional) config
+ * since busReset event activity is very demanding
+ * (keywords: busReset screaming IRQ storm)
+ * and thus undesired where possible to skip.
+ */
+#define CFG_BUSRESET_TRACK_IRQ_EVENTS 0x0100
+#define CFG_BUSRESET_DETECT_LOCKUP 0x0200 /* I'm really wondering whether there is an underlying cause (misconfiguration?) for this issue... */
+#define CFG_BUSRESET_SHORT 0x0400 /* OHCI >= 1.1 */
+#define CFG_BUSRESET_TRY_LONG_AFTER_SHORT 0x0800
+#define CFG_BUSRESET_MASK_IRQ_EVENT 0x1000
+
+static inline u32 reg_read(const struct fw_ohci *ohci, int offset)
+{
+	return readl(ohci->registers + offset);
+}
+
 static void log_irqs(struct fw_ohci *ohci, u32 evt)
 {
+	bool excessive_logging;
+
 	if (likely(!(param_debug &
 			(OHCI_PARAM_DEBUG_IRQS | OHCI_PARAM_DEBUG_BUSRESETS))))
 		return;
@@ -386,8 +524,16 @@
 	    !(evt & OHCI1394_busReset))
 		return;
 
-	ohci_notice(ohci, "IRQ %08x%s%s%s%s%s%s%s%s%s%s%s%s%s%s%s\n", evt,
+	excessive_logging =
+		(ohci->br_stats.br_current.busReset_period_duration_count > 100);
+	if (excessive_logging)
+		return;
+
+	ohci_debug(ohci, "IRQ IntEventSet %08x\n", reg_read(ohci, OHCI1394_IntEventSet));
+
+	ohci_notice(ohci, "IRQ %08x%s%s%s%s%s%s%s%s%s%s%s%s%s%s%s%s\n", evt,
 	    evt & OHCI1394_selfIDComplete	? " selfID"		: "",
+	    evt & OHCI1394_selfIDComplete2	? " selfID2"		: "",
 	    evt & OHCI1394_RQPkt		? " AR_req"		: "",
 	    evt & OHCI1394_RSPkt		? " AR_resp"		: "",
 	    evt & OHCI1394_reqTxComplete	? " AT_req"		: "",
@@ -401,8 +547,9 @@
 	    evt & OHCI1394_regAccessFail	? " regAccessFail"	: "",
 	    evt & OHCI1394_unrecoverableError	? " unrecoverableError"	: "",
 	    evt & OHCI1394_busReset		? " busReset"		: "",
-	    evt & ~(OHCI1394_selfIDComplete | OHCI1394_RQPkt |
-		    OHCI1394_RSPkt | OHCI1394_reqTxComplete |
+	    evt & ~(OHCI1394_selfIDComplete | OHCI1394_selfIDComplete2 |
+		    OHCI1394_RQPkt | OHCI1394_RSPkt |
+		    OHCI1394_reqTxComplete |
 		    OHCI1394_respTxComplete | OHCI1394_isochRx |
 		    OHCI1394_isochTx | OHCI1394_postedWriteErr |
 		    OHCI1394_cycleTooLong | OHCI1394_cycle64Seconds |
@@ -537,14 +684,15 @@
 	}
 }
 
-static inline void reg_write(const struct fw_ohci *ohci, int offset, u32 data)
+/* This info could eventually be kept in an ohci instance member. */
+static inline u32 ohci_version_get(const struct fw_ohci *ohci)
 {
-	writel(data, ohci->registers + offset);
+	return reg_read(ohci, OHCI1394_Version) & 0x00ff00ff;;
 }
 
-static inline u32 reg_read(const struct fw_ohci *ohci, int offset)
+static inline bool ohci_is_11(const struct fw_ohci *ohci)
 {
-	return readl(ohci->registers + offset);
+	return (ohci_version_get(ohci) >= OHCI_VERSION_1_1);
 }
 
 static inline void flush_writes(const struct fw_ohci *ohci)
@@ -554,6 +702,65 @@
 }
 
 /*
+ * NOTE: 1.2 ch. 4 Register addressing
+ * says that even with LPS == 1,
+ * access to registers in PHY clock domain
+ * during normal operation sometimes is not possible:
+ * "shall verify accesses" ... "against IntEvent.regAccessFail".
+ */
+static inline void reg_write(const struct fw_ohci *ohci, int offset, u32 data)
+{
+	writel(data, ohci->registers + offset);
+	flush_writes(ohci);
+}
+
+static inline void reg_set_clear__init(const struct fw_ohci *ohci, int offset)
+{
+	/*
+	 * 1.2 clause 2.1.4.2:
+	 * "write all ones" ... "ensure" ... "known value"
+	 */
+	reg_write(ohci, offset, ~0);
+}
+
+static void ohci_reg_write_ConfigROMmap_verified(const struct fw_ohci *ohci, u32 next_config_rom_bus)
+{
+	/* @REF_12 5.5.6 "shall start on a 1K byte boundary" */
+	bool alignment_boundary_ok = !(next_config_rom_bus & (0x400 - 1));
+	if (unlikely(!alignment_boundary_ok))
+		ohci_err(ohci, "ConfigROMmap value (%04x) not 1kB-aligned\n",
+			next_config_rom_bus);
+	reg_write(ohci, OHCI1394_ConfigROMmap, next_config_rom_bus);
+}
+
+static void ohci_config_rom_log(const struct fw_ohci *ohci)
+{
+	u32 reg = reg_read(ohci, OHCI1394_BusOptions);
+
+	u32 link_spd = reg & 0x7;
+	u32 generation = reg >> 4 & 0xf;
+	u32 max_ROM = reg >> 8 & 0x3;
+	u32 max_packet_size = 1<<(((reg>>12)&0xf)+1);
+	u32 cyc_clk_acc = reg >> 16 & 0xff;
+	u32 pmc = reg >> 27 & 0x1;
+	u32 bmc = reg >> 28 & 0x1;
+	u32 isc = reg >> 29 & 0x1;
+	u32 cmc = reg >> 30 & 0x1;
+	u32 irmc = reg >> 31 & 0x1;
+
+	if (max_packet_size < 512) {
+		ohci_notice(ohci, "warning: Invalid max packet size of %u\n", max_packet_size);
+	}
+
+	ohci_debug(ohci, "config rom:\n"
+		"BusOptions: link_spd:%u generation:%u max_ROM:%u max_rec:%u\n"
+		"cyc_clk_acc:%u pmc:%u bmc:%u isc:%u cmc:%u irmc:%u\n",
+		link_spd, generation, max_ROM, max_packet_size,
+		cyc_clk_acc, pmc, bmc, isc, cmc, irmc
+	);
+}
+
+/*
  * Beware!  read_phy_reg(), write_phy_reg(), update_phy_reg(), and
  * read_paged_phy_reg() require the caller to hold ohci->phy_reg_mutex.
  * In other words, only use ohci_read_phy_reg() and ohci_update_phy_reg()
@@ -580,6 +787,10 @@
 		if (i >= 3)
 			msleep(1);
 	}
+	/*
+	 * This may happen when FIXME...
+	 * See also OHCI1394_regAccessFail.
+	 */
 	ohci_err(ohci, "failed to read phy reg %d\n", addr);
 	dump_stack();
 
@@ -603,6 +814,10 @@
 		if (i >= 3)
 			msleep(1);
 	}
+	/*
+	 * This may happen when FIXME...
+	 * See also OHCI1394_regAccessFail.
+	 */
 	ohci_err(ohci, "failed to write phy reg %d, val %u\n", addr, val);
 	dump_stack();
 
@@ -662,6 +877,82 @@
 	return ret;
 }
 
+#if 0
+static void ohci_phy_regs_dump(struct fw_ohci *ohci, const char *where)
+{
+	ohci_notice(ohci, "ohci_phy_regs_dump() [%s]\n"
+		"4: %08x\n", where,
+		ohci_read_phy_reg(&ohci->card, 4)
+	);
+}
+#endif
+
+static void ohci_regs_dump(struct fw_ohci *ohci, const char *where)
+{
+	ohci_notice(ohci, "ohci_regs_dump() [%s]\n", where);
+	ohci_notice(ohci, "ATRetries: %08x\n", reg_read(ohci, OHCI1394_ATRetries));
+	ohci_notice(ohci, "BusOptions: %08x\n", reg_read(ohci, OHCI1394_BusOptions));
+	ohci_notice(ohci, "HCControlClear: %08x\n", reg_read(ohci, OHCI1394_HCControlClear));
+	ohci_notice(ohci, "SelfIDBuffer: %08x\n", reg_read(ohci, OHCI1394_SelfIDBuffer));
+	ohci_notice(ohci, "SelfIDCount: %08x\n", reg_read(ohci, OHCI1394_SelfIDCount));
+	ohci_notice(ohci, "IntEventSet: %08x\n", reg_read(ohci, OHCI1394_IntEventSet));
+	ohci_notice(ohci, "IntMaskSet: %08x\n", reg_read(ohci, OHCI1394_IntMaskSet));
+	ohci_notice(ohci, "AsReqFilterHiSet: %08x\n", reg_read(ohci, OHCI1394_AsReqFilterHiSet));
+	ohci_notice(ohci, "InitialBandwidthAvailable: %08x\n", reg_read(ohci, OHCI1394_InitialBandwidthAvailable));
+	ohci_notice(ohci, "InitialChannelsAvailableHi: %08x\n", reg_read(ohci, OHCI1394_InitialChannelsAvailableHi));
+	ohci_notice(ohci, "InitialChannelsAvailableLo: %08x\n", reg_read(ohci, OHCI1394_InitialChannelsAvailableLo));
+	ohci_notice(ohci, "InitialChannelsAvailableLo: %08x\n", reg_read(ohci, OHCI1394_InitialChannelsAvailableLo));
+	ohci_notice(ohci, "FairnessControl: %08x\n", reg_read(ohci, OHCI1394_FairnessControl));
+	ohci_notice(ohci, "LinkControlSet: %08x\n", reg_read(ohci, OHCI1394_LinkControlSet));
+	ohci_notice(ohci, "NodeID: %08x\n", reg_read(ohci, OHCI1394_NodeID));
+	ohci_notice(ohci, "IsochronousCycleTimer: %08x\n", reg_read(ohci, OHCI1394_IsochronousCycleTimer));
+
+	/* ohci_phy_regs_dump(ohci, where); */
+}
+
+static void busReset_stats_clear(struct busReset_stats *br_stats)
+{
+	memset(&br_stats, 0, sizeof(struct busReset_stats));
+}
+
+static void busReset_stats_summarize(struct fw_ohci *ohci, const struct busReset_stats *br_stats, const char *where)
+{
+	ohci_notice(ohci,
+		"busReset stats [%s]: duration %u, phase_state %u, num_attempt_continue %u, num_attempt_extra_busReset %u\n",
+		where,
+		br_stats->br_current.busReset_period_duration_count,
+		br_stats->br_current.phase_state,
+		br_stats->num_attempt_continue,
+		br_stats->num_attempt_extra_busReset
+	);
+}
+
+static bool busReset_state_is_busReset_lockup(const struct busReset_stats *br_stats)
+{
+	return (br_stats->br_current.busReset_period_duration_count
+		>= BUSRESET_MAX_EVENTS);
+}
+
+
+static void busReset_state_jump(struct busReset_stats *br_stats, enum busReset_phase_state ps)
+{
+	br_stats->br_current.phase_state = ps;
+}
+
+static void busReset_next(struct busReset_stats *br_stats)
+{
+	memset(&br_stats->br_current, 0, sizeof(struct busReset_current));
+}
+
+static void busReset_state_completion(struct fw_ohci *ohci, bool success)
+{
+	const char *where = success ?
+		"busReset_state_completion (success)" :
+		"busReset_state_completion (FAILED)";
+	busReset_stats_summarize(ohci, &ohci->br_stats, where);
+	busReset_stats_clear(&ohci->br_stats);
+}
+
 static inline dma_addr_t ar_buffer_bus(struct ar_context *ctx, unsigned int i)
 {
 	return page_private(ctx->pages[i]);
@@ -710,6 +1001,7 @@
 
 		ohci_err(ohci, "AR error: %s; DMA stopped\n", error_msg);
 	}
+	/* FIXME: verify stopped? 3.2.1.3 Stopping a Context */
 	/* FIXME: restart? */
 }
 
@@ -1222,7 +1514,9 @@
 
 	reg_write(ohci, COMMAND_PTR(ctx->regs),
 		  le32_to_cpu(ctx->last->branch_address));
+	flush_writes(ohci);
 	reg_write(ohci, CONTROL_CLEAR(ctx->regs), ~0);
+	flush_writes(ohci);
 	reg_write(ohci, CONTROL_SET(ctx->regs), CONTEXT_RUN | extra);
 	ctx->running = true;
 	flush_writes(ohci);
@@ -1883,15 +2177,38 @@
 	return self_id_count;
 }
 
-static void bus_reset_work(struct work_struct *work)
+/* Rough description of bus reset whereabouts:
+   TODO list which situations trigger a bus reset.
+
+   Bus reset consists of the following phases:
+   - reset
+     Specs say that the moment that busReset bit is indicated,
+     selfIDComplete bit needs to have been cleared.
+   - tree identify
+   - Self ID phase
+     Once Self ID phase complete:
+     IntEvent.selfIDComplete and .selfIDComplete2 are set to inform S/W
+     that bus init self ID packets have been received.
+
+   Relevant specs parts:
+   - OHCI 1.1 C.6 Self ID Receive
+ */
+static void bus_reset_work_inner(struct fw_ohci *ohci, bool *reset_success_complete)
 {
-	struct fw_ohci *ohci =
-		container_of(work, struct fw_ohci, bus_reset_work);
 	int self_id_count, generation, new_generation, i, j;
 	u32 reg;
 	void *free_rom = NULL;
 	dma_addr_t free_rom_bus = 0;
 	bool is_new_root;
+	u32 evtAll;
+	u32 evtClear = 0;
+	//u32 maskClear = 0;
+
+	*reset_success_complete = false; /* be pessimistic */
+
+	ohci_debug(ohci, "bus_reset_work enter\n");
+
+	ohci_regs_dump(ohci, "busReset enter");
 
 	reg = reg_read(ohci, OHCI1394_NodeID);
 	if (!(reg & OHCI1394_NodeID_idValid)) {
@@ -1903,6 +2220,7 @@
 		ohci_notice(ohci, "malconfigured bus\n");
 		return;
 	}
+
 	ohci->node_id = reg & (OHCI1394_NodeID_busNumber |
 			       OHCI1394_NodeID_nodeNumber);
 
@@ -1997,6 +2315,12 @@
 	spin_lock_irq(&ohci->lock);
 
 	ohci->generation = -1; /* prevent AT packet queueing */
+
+	/*
+	 * Clear the "ContextControl.run bits for both Asynchronous Transmit contexts"
+	 * and ensure "both ContextControl.active fields are zero"
+	 * (configure CONTEXT_RUN / CONTEXT_ACTIVE parts).
+	 */
 	context_stop(&ohci->at_request_ctx);
 	context_stop(&ohci->at_response_ctx);
 
@@ -2007,13 +2331,81 @@
 	 * packets in the AT queues and software needs to drain them.
 	 * Some OHCI 1.1 controllers (JMicron) apparently require this too.
 	 */
-	at_context_flush(&ohci->at_request_ctx);
-	at_context_flush(&ohci->at_response_ctx);
+	bool feat_busReset_flush_at_context = true;
+	if (feat_busReset_flush_at_context) {
+		at_context_flush(&ohci->at_request_ctx);
+		at_context_flush(&ohci->at_response_ctx);
+	}
 
 	spin_lock_irq(&ohci->lock);
 
 	ohci->generation = generation;
-	reg_write(ohci, OHCI1394_IntEventClear, OHCI1394_busReset);
+
+	evtAll = reg_read(ohci, OHCI1394_IntEventSet);
+
+	bool needClear_selfIDComplete2 = (evtAll & OHCI1394_selfIDComplete2);
+	needClear_selfIDComplete2 = false;
+	if (needClear_selfIDComplete2) {
+		/*
+		 * OHCI 1.1 11.5: "The IntEvent.selfIDComplete2
+		 * shall only be cleared through the IntEventClear register."
+		 * OHCI 1.1 C.6 Self ID Receive: "The IntEvent.selfIDComplete2 bit
+		 * is only cleared by a write to IntEventClear,
+		 * and may be used to eliminate spurious interrupt events
+		 * caused by fast back-to-back bus resets."
+		 */
+		evtClear |= OHCI1394_selfIDComplete2;
+	}
+
+	bool needClear_cycleLost = (evtAll & OHCI1394_cycleLost);
+	needClear_cycleLost = false;
+	if (needClear_cycleLost)
+		evtClear |= OHCI1394_cycleLost;
+
+	if (ohci->cfg & CFG_BUSRESET_TRACK_IRQ_EVENTS) {
+		if (evtAll & OHCI1394_busReset) {
+			bool selfID_phase_completed =
+				(phase_state_selfIDComplete_ack ==
+					ohci->br_stats.br_current.phase_state);
+			bool needClear_busReset = selfID_phase_completed;
+			if (needClear_busReset) {
+				/* Once we think we figured out (above)
+				 * that all bus reset processing phases are successfully completed,
+				 * clear busReset interrupt flag -
+				 * note that OTOH as long as we *think* it's not completed,
+				 * there will be no clear (--> busReset IRQ activity may continue!!).
+				 * Thus, any bailout above ought to be logged prominently.
+				 */
+				/* https://bugzilla.redhat.com/show_bug.cgi?id=244576#c36 */
+				ohci_debug(ohci, "clearing busReset IRQ flag\n");
+				evtClear |= OHCI1394_busReset;
+				//maskClear |= OHCI1394_busReset;
+			}
+		}
+	}
+	if (evtAll & OHCI1394_selfIDComplete) {
+		evtClear |= OHCI1394_selfIDComplete;
+		busReset_state_jump(&ohci->br_stats, phase_state_selfIDComplete_ack);
+		bool handle_state_busReset_ack = (ohci->cfg & CFG_BUSRESET_TRACK_IRQ_EVENTS);
+		if (!handle_state_busReset_ack)
+			busReset_state_jump(&ohci->br_stats, phase_state_busReset_ack);
+	}
+	if (0 != evtClear) {
+		u32 reg;
+
+		ohci_debug(ohci, "write OHCI1394_IntEventClear %08x\n", evtClear);
+		reg_write(ohci, OHCI1394_IntEventClear, evtClear);
+		reg = reg_read(ohci, OHCI1394_IntEventSet);
+		ohci_debug(ohci, "IntEventSet now: %08x\n", reg);
+		bool need_verify_busReset_cleared = (evtClear & OHCI1394_busReset);
+		if (need_verify_busReset_cleared) {
+			if (reg & OHCI1394_busReset) {
+				ohci_err(ohci, "failed to clear OHCI1394_busReset\n");
+				return;
+			} else
+				busReset_state_jump(&ohci->br_stats, phase_state_busReset_ack);
+		}
+	}
 
 	if (ohci->quirks & QUIRK_RESET_PACKET)
 		ohci->request_generation = generation;
@@ -2066,6 +2458,112 @@
 				 self_id_count, ohci->self_id_buffer,
 				 ohci->csr_state_setclear_abdicate);
 	ohci->csr_state_setclear_abdicate = false;
+
+	*reset_success_complete = (phase_state_busReset_ack == ohci->br_stats.br_current.phase_state);
+	ohci_debug(ohci, "busReset handling end (%s)\n",
+		*reset_success_complete ? "success" : "to be continued");
+	ohci_regs_dump(ohci, "busReset end");
+
+}
+
+struct busReset_decisions {
+	bool try_continue_ongoing_reset;
+	bool try_new_busReset_attempt;
+	bool choose_short_reset; /* side note: short reset is 1394a only!! */
+};
+
+/*
+ * Structural helper
+ * (implement some nicely central state tracking handling,
+ * reduce indenting, etc.)
+ */
+static void busReset_state_decide(struct fw_ohci *ohci, struct busReset_decisions *decisions)
+{
+	struct busReset_stats *br_stats = &ohci->br_stats;
+
+	const int max_attempts_continue_current_busReset = 5;
+	const int max_attempts_extra_busReset = 3;
+
+	bool try_continue_ongoing_reset = false;
+	bool try_new_busReset_attempt = false;
+	bool choose_short_reset = (ohci->cfg & CFG_BUSRESET_SHORT);
+
+	bool need_new_reset;
+
+	memset(decisions, 0, sizeof(struct busReset_decisions));
+
+	if (++(br_stats->num_attempt_continue) <=
+			max_attempts_continue_current_busReset) {
+		bool duration_still_ok =
+			!(
+				busReset_state_is_busReset_lockup(br_stats)
+			);
+		if (duration_still_ok)
+			try_continue_ongoing_reset = true;
+	}
+
+	need_new_reset = (!try_continue_ongoing_reset);
+
+	if (need_new_reset) {
+		if (++(br_stats->num_attempt_extra_busReset) <= max_attempts_extra_busReset)
+			try_new_busReset_attempt = true;
+		if (ohci->cfg & CFG_BUSRESET_TRY_LONG_AFTER_SHORT)
+			choose_short_reset = (br_stats->num_attempt_extra_busReset < 3);
+	}
+
+	decisions->try_continue_ongoing_reset = try_continue_ongoing_reset;
+	decisions->try_new_busReset_attempt = try_new_busReset_attempt;
+	decisions->choose_short_reset = choose_short_reset;
+}
+
+/*
+ * Wraps the inner handler
+ * in order to cleanly provide some recovery mechanisms.
+  */
+static void bus_reset_work(struct work_struct *work)
+{
+	struct fw_ohci *ohci =
+		container_of(work, struct fw_ohci, bus_reset_work);
+
+	for (;;) {
+		struct busReset_decisions decide;
+		bool reset_success_complete = false;
+
+		bus_reset_work_inner(ohci, &reset_success_complete);
+
+		if (likely(reset_success_complete))
+		{
+			busReset_state_completion(ohci, true);
+			return;
+		}
+
+		busReset_state_decide(ohci, &decide);
+		if (decide.try_continue_ongoing_reset) {
+			/*
+			 * Simply continue current attempt
+			 * (new loop iteration)
+			 */
+		} else
+		if (decide.try_new_busReset_attempt) {
+			bool delayed = true;
+			bool short_reset = decide.choose_short_reset;
+			ohci_debug(ohci, "next bus reset attempt (short %d)\n", short_reset);
+			fw_schedule_bus_reset(&ohci->card, delayed, short_reset);
+			busReset_next(&ohci->br_stats);
+			/*
+			 * State handling:
+			 * A new bus reset will set up everything *anew*,
+			 * thus this current bus reset handler execution instance
+			 * (which got launched by the *last*-instance IRQ event)
+			 * needs to bail out.
+			 */
+			return;
+		} else {
+			busReset_state_completion(ohci, false);
+			return;
+		}
+
+	}
 }
 
 static irqreturn_t irq_handler(int irq, void *data)
@@ -2073,22 +2571,160 @@
 	struct fw_ohci *ohci = data;
 	u32 event, iso_event;
 	int i;
+	static unsigned int irq_count;
+	u32 eventSet;
+
+	++irq_count;
 
+	unsigned int emergency_mod = 50000;
+
+	bool emergency_handling = (irq_count % emergency_mod == 0);
+	if (unlikely(emergency_handling))
+	{
+		ohci_regs_dump(ohci, "emergency");
+	}
+
+	/* [reading IntEventClear (rather than IntEventSet)
+	 * reads _masked_ version of IntEvent reg
+	 * (i.e. only those events that are configured
+	 * to actively trigger an IRQ).]
+	 */
 	event = reg_read(ohci, OHCI1394_IntEventClear);
 
+	eventSet = reg_read(ohci, OHCI1394_IntEventSet);
+	//if (eventSet & OHCI1394_selfIDComplete)
+	//{
+	//	ohci_regs_dump(ohci, "selfIDComplete");
+	//}
+
 	if (!event || !~event)
+	{
 		return IRQ_NONE;
+	}
+
+	/* NOTE: while we are being IRQ-invoked only for those events
+	 * that we decided to unmask,
+	 * I have a hunch that we also ought to take care
+	 * of clearing some other non-IRQ-raising bits
+	 * (those of the full non-masked range in IntEventSet)
+	 * when and where exactly needed.
+	 */
+	u32 eventClear = event;
+
+	if (event & OHCI1394_busReset) {
+		bool busReset_started = (0 == ohci->br_stats.br_current.busReset_period_duration_count++);
+		//if (busReset_started) {
+		//	ohci_regs_dump(ohci, "busReset_started");
+		//}
+
+		// FIXME test this
+		if (ohci->cfg & CFG_BUSRESET_MASK_IRQ_EVENT) {
+			/* Comment adopted from @REF_DRV_IEEE1394 and reworded:
+			 * The busReset event bit can't/shouldn't be cleared
+			 * during the selfID phase (see specs),
+			 * so we disable busReset interrupts, to
+			 * avoid burying the cpu in interrupt requests. */
+			reg_write(ohci, OHCI1394_IntMaskClear, OHCI1394_busReset);
+		}
+		if (ohci->cfg & CFG_BUSRESET_DETECT_LOCKUP) {
+			/*
+			 * Processing may lockup
+			 * *prior* to selfIDComplete event,
+			 * so since our busReset handler
+			 * (probably rightfully?) gets activated
+			 * post selfID phase (on selfIDComplete) only,
+			 * lockup handling needs to reside
+			 * in busReset-specific event handler part.
+			 */
+			if (unlikely(busReset_state_is_busReset_lockup(&ohci->br_stats))) {
+				fw_schedule_bus_reset(&ohci->card, false, false);
+				busReset_next(&ohci->br_stats);
+				ohci_err(ohci, "Detected bus-reset loop. Forced a bus reset!");
+			}
+		}
+	}
 
 	/*
 	 * busReset and postedWriteErr must not be cleared yet
 	 * (OHCI 1.1 clauses 7.2.3.2 and 13.2.8.1)
 	 */
-	reg_write(ohci, OHCI1394_IntEventClear,
-		  event & ~(OHCI1394_busReset | OHCI1394_postedWriteErr));
-	log_irqs(ohci, event);
+	bool quirkNeedImmediateBusResetClear = false;
+	if (quirkNeedImmediateBusResetClear) {
+		//ohci_notice(ohci, "quirkNeedImmediateBusResetClear\n");
+	} else {
+		eventClear &= ~(OHCI1394_busReset);
+	}
+	eventClear &= ~(OHCI1394_postedWriteErr);
+	eventClear &= ~(OHCI1394_selfIDComplete);
+	if (0 != eventClear)
+	{
+		u32 frequent_types = (
+			OHCI1394_reqTxComplete |
+			OHCI1394_respTxComplete |
+			OHCI1394_ARRQ |
+			OHCI1394_ARRS |
+			OHCI1394_RQPkt |
+			OHCI1394_RSPkt |
+			OHCI1394_isochTx |
+			OHCI1394_isochRx
+		);
+		bool is_frequent_types_only =
+			(
+				(eventClear & frequent_types) &&
+				(!(eventClear & ~(frequent_types)))
+			);
+		bool skip_print = (is_frequent_types_only);
+		if (!skip_print) {
+			ohci_debug(ohci, "clearing %08x\n", eventClear);
+		}
+		reg_write(ohci, OHCI1394_IntEventClear,
+			  eventClear);
+	}
+	bool do_log_irqs = false;
+	static u32 eventOld;
+	if (eventOld != event)
+	{
+		eventOld = event;
+		do_log_irqs = true;
+	}
+	else
+	{
+		// FIXME: do_log if (!broken_text_handling)
+		do_log_irqs = (emergency_handling);
+		// FIXME move into clean emergency handling part...
+		if (do_log_irqs)
+		{
+			ohci_debug(ohci, "OHCI1394_SelfIDCount: %08x\n",
+				reg_read(ohci, OHCI1394_SelfIDCount));
+		}
+	}
 
+	if (do_log_irqs)
+		log_irqs(ohci, event);
+
+	// I believe that signalling of busReset bit
+	// is the one that we need to listen for here,
+	// and as long as that one remains set
+	// and bus reset processing is not finished,
+	// we do need to re-invoke the bus_reset_work handler,
+	// to let it correctly gather any and all state progress
+	// which happens during busReset.
+	// Hrmm, nope, hooking on busReset
+	// would cause bus_reset_work
+	// to get relaunched all the time (--> lockup).
+	// Thus not doable currently, and not sure whether we want this...
+	//if (event & OHCI1394_busReset)
 	if (event & OHCI1394_selfIDComplete)
-		queue_work(selfid_workqueue, &ohci->bus_reset_work);
+	{
+		// FIXME: is prio too low?? (gets drowned by log_irqs() traffic)
+		if (likely(!work_busy(&ohci->bus_reset_work)))
+		{
+			//ohci_regs_dump(ohci, "selfIDComplete");
+			queue_work(selfid_workqueue, &ohci->bus_reset_work);
+		}
+		//else
+		//	ohci_debug(ohci, "bus_reset_work() BUSY!?\n");
+	}
 
 	if (event & OHCI1394_RQPkt)
 		tasklet_schedule(&ohci->ar_request_ctx.tasklet);
@@ -2198,15 +2834,20 @@
 		memset(&dest[length], 0, CONFIG_ROM_SIZE - size);
 }
 
+/* 1394a enh. @REF_12:PRE 5.7.2 linkEnable.Set */
 static int configure_1394a_enhancements(struct fw_ohci *ohci)
 {
 	bool enable_1394a;
 	int ret, clear, set, offset;
 
+	ohci_notice(ohci, "configure_1394a_enhancements enter\n");
+
 	/* Check if the driver should configure link and PHY. */
 	if (!(reg_read(ohci, OHCI1394_HCControlSet) &
-	      OHCI1394_HCControl_programPhyEnable))
+	      OHCI1394_HCControl_programPhyEnable)) {
+		ohci_debug(ohci, "1394a enhancements software config not desired - skipping.");
 		return 0;
+	}
 
 	/* Paranoia: check whether the PHY supports 1394a, too. */
 	enable_1394a = false;
@@ -2221,6 +2862,8 @@
 			enable_1394a = true;
 	}
 
+	ohci_debug(ohci, "configure_1394a_enhancements enable_1394a %d\n", enable_1394a);
+
 	if (ohci->quirks & QUIRK_NO_1394A)
 		enable_1394a = false;
 
@@ -2278,11 +2921,17 @@
 	u32 lps, version, irqs;
 	int i, ret;
 
+	ohci_notice(ohci, "enter ohci_enable\n");
+
+	reg_set_clear__init(ohci, OHCI1394_HCControlClear);
+
 	if (software_reset(ohci)) {
 		ohci_err(ohci, "failed to reset ohci card\n");
 		return -EBUSY;
 	}
 
+	//msleep(50);
+
 	/*
 	 * Now enable LPS, which we need in order to start accessing
 	 * most of the registers.  In fact, on some cards (ALI M5251),
@@ -2299,6 +2948,7 @@
 	reg_write(ohci, OHCI1394_HCControlSet,
 		  OHCI1394_HCControl_LPS |
 		  OHCI1394_HCControl_postedWriteEnable);
+	//	  OHCI1394_HCControl_LPS);
 	flush_writes(ohci);
 
 	for (lps = 0, i = 0; !lps && i < 3; i++) {
@@ -2312,6 +2962,11 @@
 		return -EIO;
 	}
 
+	/* 1.2 clause 5.7.3 *"and, when the PHY clock has started"* !! */
+
+
+	//msleep(50);
+
 	if (ohci->quirks & QUIRK_TI_SLLZ059) {
 		ret = probe_tsb41ba3d(ohci);
 		if (ret < 0)
@@ -2326,6 +2981,8 @@
 		  OHCI1394_HCControl_noByteSwapData);
 
 	reg_write(ohci, OHCI1394_SelfIDBuffer, ohci->self_id_bus);
+
+	reg_set_clear__init(ohci, OHCI1394_LinkControlClear);
 	reg_write(ohci, OHCI1394_LinkControlSet,
 		  OHCI1394_LinkControl_cycleTimerEnable |
 		  OHCI1394_LinkControl_cycleMaster);
@@ -2343,7 +3000,7 @@
 			reg_write(ohci, OHCI1394_IsoRcvContextControlClear(i),
 				  IR_CONTEXT_MULTI_CHANNEL_MODE);
 
-	version = reg_read(ohci, OHCI1394_Version) & 0x00ff00ff;
+	version = ohci_version_get(ohci);
 	if (version >= OHCI_VERSION_1_1) {
 		reg_write(ohci, OHCI1394_InitialChannelsAvailableHi,
 			  0xfffffffe);
@@ -2357,8 +3014,8 @@
 	card->priority_budget_implemented = ohci->pri_req_max != 0;
 
 	reg_write(ohci, OHCI1394_PhyUpperBound, FW_MAX_PHYSICAL_RANGE >> 16);
-	reg_write(ohci, OHCI1394_IntEventClear, ~0);
-	reg_write(ohci, OHCI1394_IntMaskClear, ~0);
+	reg_set_clear__init(ohci, OHCI1394_IntEventClear);
+	reg_set_clear__init(ohci, OHCI1394_IntMaskClear);
 
 	ret = configure_1394a_enhancements(ohci);
 	if (ret < 0)
@@ -2411,7 +3068,7 @@
 	reg_write(ohci, OHCI1394_ConfigROMhdr, 0);
 	reg_write(ohci, OHCI1394_BusOptions,
 		  be32_to_cpu(ohci->next_config_rom[2]));
-	reg_write(ohci, OHCI1394_ConfigROMmap, ohci->next_config_rom_bus);
+	ohci_reg_write_ConfigROMmap_verified(ohci, ohci->next_config_rom_bus);
 
 	reg_write(ohci, OHCI1394_AsReqFilterHiSet, 0x80000000);
 
@@ -2425,25 +3082,59 @@
 		OHCI1394_unrecoverableError |
 		OHCI1394_cycleTooLong |
 		OHCI1394_masterIntEnable;
-	if (param_debug & OHCI_PARAM_DEBUG_BUSRESETS)
+	if (ohci->cfg & CFG_BUSRESET_TRACK_IRQ_EVENTS)
 		irqs |= OHCI1394_busReset;
 	reg_write(ohci, OHCI1394_IntMaskSet, irqs);
 
-	reg_write(ohci, OHCI1394_HCControlSet,
-		  OHCI1394_HCControl_linkEnable |
+	/*
+	 * BIBimageValid.Set @REF_12:PRE 5.7 linkEnable.Set.
+	 * Thus would think it's better
+	 * to set this bit separately,
+	 * i.e. do *prior* to finally activating linkEnable.
+	 */
+	if (ohci->cfg & CFG_ROM_IMAGE_SET_VALID) {
+		reg_write(ohci, OHCI1394_HCControlSet,
 		  OHCI1394_HCControl_BIBimageValid);
+		flush_writes(ohci);
+	}
+
+	reg_write(ohci, OHCI1394_HCControlSet,
+		  OHCI1394_HCControl_linkEnable);
 
+	/*
+	 * "RcvSelfID bit" ...
+	 * "Before setting this bit," ... "ensure" ... "self-ID receive buffer"
+	 * ... "accidental" ... "match will not occur."
+	 */
+	ohci->self_id[0] = -1;
 	reg_write(ohci, OHCI1394_LinkControlSet,
 		  OHCI1394_LinkControl_rcvSelfID |
 		  OHCI1394_LinkControl_rcvPhyPkt);
 
-	ar_context_run(&ohci->ar_request_ctx);
-	ar_context_run(&ohci->ar_response_ctx);
-
 	flush_writes(ohci);
 
+	//msleep(50);
+
+	ohci_config_rom_log(ohci);
+
+	/* Don't accept phy packets into AR request context */
+	//reg_write(ohci, OHCI1394_LinkControlClear, OHCI1394_LinkControl_rcvPhyPkt);
+
 	/* We are ready to go, reset bus to finish initialization. */
-	fw_schedule_bus_reset(&ohci->card, false, true);
+	bool short_reset = (ohci->cfg & CFG_BUSRESET_SHORT);
+	fw_schedule_bus_reset(&ohci->card, false, short_reset);
+
+	//msleep(5000); // ???
+
+	/*
+	 * See OHCI 1.2 clause 5.7.3: seems to demand ContextControl.run
+	 * to be activated *last*.
+	 */
+	ar_context_run(&ohci->ar_request_ctx);
+	ar_context_run(&ohci->ar_response_ctx);
+
+	//reg_write(ohci, OHCI1394_LinkControlSet,
+	//	  OHCI1394_LinkControl_rcvPhyPkt);
 
 	return 0;
 }
@@ -2514,7 +3205,7 @@
 	ohci->next_header = config_rom[0];
 	ohci->next_config_rom[0] = 0;
 
-	reg_write(ohci, OHCI1394_ConfigROMmap, ohci->next_config_rom_bus);
+	ohci_reg_write_ConfigROMmap_verified(ohci, ohci->next_config_rom_bus);
 
 	spin_unlock_irq(&ohci->lock);
 
@@ -3044,10 +3735,14 @@
 	u32 control = IR_CONTEXT_ISOCH_HEADER, match;
 	int index;
 
+	ohci_notice(ohci, "ohci_start_iso\n");
+
 	/* the controller cannot start without any queued packets */
 	if (ctx->context.last->branch_address == 0)
 		return -ENODATA;
 
+	ohci_notice(ohci, "ohci_start_iso DO (OHCI1394_NodeID %08x)\n", reg_read(ohci, OHCI1394_NodeID));
+
 	switch (ctx->base.type) {
 	case FW_ISO_CONTEXT_TRANSMIT:
 		index = ctx - ohci->it_context_list;
@@ -3628,6 +4323,31 @@
 	if (param_quirks)
 		ohci->quirks = param_quirks;
 
+	version = ohci_version_get(ohci);
+
+	if (!(ohci->quirks & QUIRK_NO_MSI))
+		ohci->cfg |= CFG_MSI;
+	if (!(ohci->quirks & QUIRK_ROM_SKIP_SET_BIBIMAGEVALID)) {
+		bool support_BIBimageValid = (version >= OHCI_VERSION_1_1);
+		if (support_BIBimageValid)
+			ohci->cfg |= CFG_ROM_IMAGE_SET_VALID;
+	}
+	if (ohci->quirks & QUIRK_BUSRESET_DETECT_LOCKUP) {
+		ohci->cfg |= CFG_BUSRESET_TRACK_IRQ_EVENTS;
+		ohci->cfg |= CFG_BUSRESET_DETECT_LOCKUP;
+	}
+
+	if (param_debug & OHCI_PARAM_DEBUG_BUSRESETS)
+		ohci->cfg |= CFG_BUSRESET_TRACK_IRQ_EVENTS;
+	if (version >= OHCI_VERSION_1_1)
+		ohci->cfg |= CFG_BUSRESET_SHORT;
+	if (ohci->cfg & CFG_BUSRESET_SHORT) {
+		bool enableLongShortBusResetAlternation = true;
+		if (enableLongShortBusResetAlternation)
+			ohci->cfg |= CFG_BUSRESET_TRY_LONG_AFTER_SHORT;
+	}
+	if (ohci->quirks & QUIRK_BUSRESET_MASK_IRQ_EVENT)
+		ohci->cfg |= CFG_BUSRESET_MASK_IRQ_EVENT;
 	/*
 	 * Because dma_alloc_coherent() allocates at least one page,
 	 * we save space by using a common buffer for the AR request/
@@ -3695,7 +4415,7 @@
 	guid = ((u64) reg_read(ohci, OHCI1394_GUIDHi) << 32) |
 		reg_read(ohci, OHCI1394_GUIDLo);
 
-	if (!(ohci->quirks & QUIRK_NO_MSI))
+	if (ohci->cfg & CFG_MSI)
 		pci_enable_msi(dev);
 	if (request_irq(dev->irq, irq_handler,
 			pci_dev_msi_enabled(dev) ? 0 : IRQF_SHARED,
@@ -3709,12 +4429,11 @@
 	if (err)
 		goto fail_irq;
 
-	version = reg_read(ohci, OHCI1394_Version) & 0x00ff00ff;
 	ohci_notice(ohci,
 		    "added OHCI v%x.%x device as card %d, "
-		    "%d IR + %d IT contexts, quirks 0x%x%s\n",
+		    "%d IR + %d IT contexts, config 0x%x (quirks 0x%x)%s\n",
 		    version >> 16, version & 0xff, ohci->card.index,
-		    ohci->n_ir, ohci->n_it, ohci->quirks,
+		    ohci->n_ir, ohci->n_it, ohci->cfg, ohci->quirks,
 		    reg_read(ohci, OHCI1394_PhyUpperBound) ?
 			", physUB" : "");
 

Andreas Mohr



