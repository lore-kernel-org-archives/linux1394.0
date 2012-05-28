Date: Mon, 28 May 2012 02:23:58 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 3/3 RFC] firewire: ohci: skip regAccessFail checks on
	Agere and VIA controllers
Message-ID: <20120528022358.2985abea@stein>
In-Reply-To: <4FC25F0B.9030205@ladisch.de>
References: <20120527171402.4085250a@stein> <20120527171819.1be65863@stein>
	<4FC25F0B.9030205@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Ayan George <ayan.george@canonical.com>, linux1394-devel@lists.sourceforge.net, "Jennifer Li (TP)" <Jennifer.Li@o2micro.com>

On May 27 Clemens Ladisch wrote:
> Stefan Richter wrote:
> > I do not have datasheets of the other Agere 1394 link layer controllers
> > but the product briefs of FW322, FW323, FW643, and FW643E state that
> > they can be configured via PCI bus commands or EEPROM to operate in
> > either OHCI 1.0 or OHCI 1.1 mode.  This implies that their PHY and their
> > PHY--link interface cannot exhibit the kind of unreliability which
> > brought the regAccessFail misfeature into OHCI 1.1.
> 
> Accesses to registers in the SCLK domain will _always_ fail without
> the clock signal; OHCI 1.1 added the regAccessFail interrupt just as
> a reporting mechanism so that these accesses wouldn't _silently_ fail
> (or generate a target abort, as in TI's first PCI-Lynx chips).

The question is not what happens while the SClk signal is off.
Rather the question is:  When can the SClk signal be off?

OHCI 1.0 is a bit muddled on this.  Clause 4 contains:

    "When HCControl.LPS is 0, the only accessible registers are Version,
    VendorID, HCControl, GUID_ROM, GUIDHi and GUIDLo.  Access to all other
    registers is undefined until HCControl.LPS is set to 1."

A sane interpretation of this is "Access to all registers is defined
while HCControl.LPS is 1".  An insane interpretation is:  "While we tell
you what not to do while LPS is 0, this specification does *not* tell you
whether those registers can or cannot be accessed while LPS is 1."

OHCI 1.1 on the other hand is pretty clear:  According to the 1.1
spec, there is no way for software to know when SClk goes on (which is
insane), and SClk is allowed to go off anytime (which is insane too; it is
possibly meant to address a note in the IEEE 1394a:2000 PHY--link
interface spec about loss of SClk in implementations where PHY and link
are independently powered).

> All LSI chips do support regAccessFail; see bit 29 of the Link Options
> register at offset 0x840: "Enables RegAccessFailEn interrupt for SCLK
> register accesses that fail."  I can actually generate this interrupt
> by accessing such registers before setting LPS.

As mentioned, I only have an FW323 rev 05 datasheet.  The sheet is
dated revision 2 from October 2001.  It says:

[Interrupt event register at offset 0x80 (set), 0x84 (clear)]
    bit 18 - "*Reserved.* Bit 18 returns 0 when read."

[Link Options at offset 0x840]
    only 6 bits documented:
    bits 5:3 - physical posted writes related
    bits 2:0 - cycle timer control related 

So this datasheet is useless.  Sigh.

However, as argued above, in order to support OHCI 1.0, these chips cannot
let SClk go amiss as long as HCControl.LPS is 1.
-- 
Stefan Richter
-=====-===-- -=-= ==-==
http://arcgraph.de/sr/



