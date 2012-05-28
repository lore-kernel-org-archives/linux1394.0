Message-ID: <4FC350AF.3090809@ladisch.de>
Date: Mon, 28 May 2012 12:17:19 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH 3/3 RFC] firewire: ohci: skip regAccessFail checks on
	Agere and VIA controllers
References: <20120527171402.4085250a@stein>	<20120527171819.1be65863@stein>	<4FC25F0B.9030205@ladisch.de>
	<20120528022358.2985abea@stein>
In-Reply-To: <20120528022358.2985abea@stein>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Ayan George <ayan.george@canonical.com>, linux1394-devel@lists.sourceforge.net, "Jennifer Li (TP)" <Jennifer.Li@o2micro.com>

Stefan Richter wrote:
> On May 27 Clemens Ladisch wrote:
>> Accesses to registers in the SCLK domain will _always_ fail without
>> the clock signal; OHCI 1.1 added the regAccessFail interrupt just as
>> a reporting mechanism so that these accesses wouldn't _silently_ fail
>> (or generate a target abort, as in TI's first PCI-Lynx chips).
>
> The question is not what happens while the SClk signal is off.
> Rather the question is:  When can the SClk signal be off?
>
> OHCI 1.0 is a bit muddled on this.  Clause 4 contains:
>
>     "When HCControl.LPS is 0, the only accessible registers are Version,
>     VendorID, HCControl, GUID_ROM, GUIDHi and GUIDLo.  Access to all other
>     registers is undefined until HCControl.LPS is set to 1."
>
> A sane interpretation of this is "Access to all registers is defined
> while HCControl.LPS is 1".  An insane interpretation is:  "While we tell
> you what not to do while LPS is 0, this specification does *not* tell you
> whether those registers can or cannot be accessed while LPS is 1."
>
> OHCI 1.1 on the other hand is pretty clear:  According to the 1.1
> spec, there is no way for software to know when SClk goes on (which is
> insane),

IEEE1394-2008 17.2.1:
| The PHY shall insure that no more than 10 ms elapse from the
| reassertion of LPS until the interface is reset.

> and SClk is allowed to go off anytime (which is insane too; it is
> possibly meant to address a note in the IEEE 1394a:2000 PHY--link
> interface spec about loss of SClk in implementations where PHY and link
> are independently powered).
> [...]
> However, as argued above, in order to support OHCI 1.0, these chips cannot
> let SClk go amiss as long as HCControl.LPS is 1.

Both OHCI 1.0 and 1.1 say (in section 5.7.3) that setting LPS just
"Allows SCLK to start", and "Software [enables] the link power status
and when SCLK has started, software can configure PHY and Link
registers".

There is no portable mechanism (exept LPS) for a driver to control SCLK,
so _no_ chip should be allowed to disable it.


Regards,
Clemens



