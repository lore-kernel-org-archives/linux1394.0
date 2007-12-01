Message-ID: <4751B283.4000004@s5r6.in-berlin.de>
Date: Sat, 01 Dec 2007 20:14:11 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack)
References: <473B8193.4020503@redhat.com>
	<4743400D.2060508@s5r6.in-berlin.de>		<47434DDD.3050807@redhat.com>
	<4743D47A.5030603@s5r6.in-berlin.de>	<59ad55d30711210849o255b1306y58afa2a27f86de0e@mail.gmail.com>	<47446A8E.40706@s5r6.in-berlin.de>
	<4745EA90.6020401@s5r6.in-berlin.de> <47460910.1080605@joow.be>
	<4746CFBD.5060801@s5r6.in-berlin.de>
In-Reply-To: <4746CFBD.5060801@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, Pieter Palmers <pieterp@joow.be>

Stefan Richter wrote:
> Pieter Palmers wrote:
>> Stefan Richter wrote:
> [OHCI 1.0 chips]
>>>> VT6306, FW323, R5Cxxx, uPD728xx,
>>> ...and TSB12LV26 too.
>>>
>>> TSB82AA2 and VT6307/6308/6312 look like about the only available OHCI
>>> 1.1 chips.  (Don't know about Uninorth and M5253.  nForce2 is known to
>>> not work at all under Juju.)
>> The O2Micro controller I have in my dell laptop is OHCI 1.1 too:
> ...
>> I also have a NEC controller that claims to be OHCI 1.1:
> 
> OK, then only one or another older types of the NEC series are OHCI 1.0.

I just noticed that all Agere/ LSI controllers --- the 1394a chips
FW321, FW322, FW323, perhaps also the 1394b chips FW420 and FW430, and
definitely also the PCIe chips FW533 (1394a) and FW643 (1394b) --- can
be configured to run either in OHCI 1.0 or OHCI 1.1 mode.  LSI's product
briefs mention either configurability via EEPROM or via "PCI bus commands".

Very strange that Apple configure their onboard FW323s to run in OHCI
1.0 mode.
-- 
Stefan Richter
-=====-=-=== ==-- ----=
http://arcgraph.de/sr/



