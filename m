Message-ID: <4FC25F0B.9030205@ladisch.de>
Date: Sun, 27 May 2012 19:06:19 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH 3/3 RFC] firewire: ohci: skip regAccessFail checks on
	Agere and VIA controllers
References: <20120527171402.4085250a@stein> <20120527171819.1be65863@stein>
In-Reply-To: <20120527171819.1be65863@stein>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Ayan George <ayan.george@canonical.com>, linux1394-devel@lists.sourceforge.net, "Jennifer Li (TP)" <Jennifer.Li@o2micro.com>

Stefan Richter wrote:
> I do not have datasheets of the other Agere 1394 link layer controllers
> but the product briefs of FW322, FW323, FW643, and FW643E state that
> they can be configured via PCI bus commands or EEPROM to operate in
> either OHCI 1.0 or OHCI 1.1 mode.  This implies that their PHY and their
> PHY--link interface cannot exhibit the kind of unreliability which
> brought the regAccessFail misfeature into OHCI 1.1.

Accesses to registers in the SCLK domain will _always_ fail without
the clock signal; OHCI 1.1 added the regAccessFail interrupt just as
a reporting mechanism so that these accesses wouldn't _silently_ fail
(or generate a target abort, as in TI's first PCI-Lynx chips).

All LSI chips do support regAccessFail; see bit 29 of the Link Options
register at offset 0x840: "Enables RegAccessFailEn interrupt for SCLK
register accesses that fail."  I can actually generate this interrupt
by accessing such registers before setting LPS.


Regards,
Clemens



