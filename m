Message-ID: <47460910.1080605@joow.be>
Date: Thu, 22 Nov 2007 23:56:16 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack)
References: <473B8193.4020503@redhat.com>
	<4743400D.2060508@s5r6.in-berlin.de>		<47434DDD.3050807@redhat.com>
	<4743D47A.5030603@s5r6.in-berlin.de>	<59ad55d30711210849o255b1306y58afa2a27f86de0e@mail.gmail.com>	<47446A8E.40706@s5r6.in-berlin.de>
	<4745EA90.6020401@s5r6.in-berlin.de>
In-Reply-To: <4745EA90.6020401@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> I wrote:
>> given that iso in Linux 2.6.22...2.6.24's Juju doesn't work for
>> quite a lot of users (all those with VT6306, FW323, R5Cxxx, uPD728xx,
> 
> ...and TSB12LV26 too.
> 
> TSB82AA2 and VT6307/6308/6312 look like about the only available OHCI
> 1.1 chips.  (Don't know about Uninorth and M5253.  nForce2 is known to
> not work at all under Juju.)

The O2Micro controller I have in my dell laptop is OHCI 1.1 too:

fw-host0: OHCI-1394 1.1 (PCI): IRQ=[19]  MMIO=[ecbff000-ecbff7ff]  Max 
Packet=[2048]  IR/IT contexts=[8/8]

03:01.4 FireWire (IEEE 1394): O2 Micro, Inc. Firewire (IEEE 1394) (rev 02)

I also have a NEC controller that claims to be OHCI 1.1:
fw-host1: OHCI-1394 1.1 (PCI): IRQ=[19]  MMIO=[8c000000-8c0007ff]  Max 
Packet=[2048]  IR/IT contexts=[4/4]

04:00.0 FireWire (IEEE 1394): NEC Corporation uPD72874 IEEE1394 OHCI 1.1 
3-port PHY-Link Ctrlr (rev 01)

Greets,

Pieter



