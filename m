Message-ID: <4746CFBD.5060801@s5r6.in-berlin.de>
Date: Fri, 23 Nov 2007 14:03:57 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack)
References: <473B8193.4020503@redhat.com>
	<4743400D.2060508@s5r6.in-berlin.de>		<47434DDD.3050807@redhat.com>
	<4743D47A.5030603@s5r6.in-berlin.de>	<59ad55d30711210849o255b1306y58afa2a27f86de0e@mail.gmail.com>	<47446A8E.40706@s5r6.in-berlin.de>
	<4745EA90.6020401@s5r6.in-berlin.de> <47460910.1080605@joow.be>
In-Reply-To: <47460910.1080605@joow.be>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Pieter Palmers wrote:
> Stefan Richter wrote:
[OHCI 1.0 chips]
>>> VT6306, FW323, R5Cxxx, uPD728xx,
>> ...and TSB12LV26 too.
>>
>> TSB82AA2 and VT6307/6308/6312 look like about the only available OHCI
>> 1.1 chips.  (Don't know about Uninorth and M5253.  nForce2 is known to
>> not work at all under Juju.)
> 
> The O2Micro controller I have in my dell laptop is OHCI 1.1 too:
...
> I also have a NEC controller that claims to be OHCI 1.1:

OK, then only one or another older types of the NEC series are OHCI 1.0.
Mine is, but it is wrapped into a CardBus card so I can't have a look at
the chip number.  lspci says "NEC Corporation IEEE 1394 [OrangeLink]
Host Controller (rev 03) (prog-if 10 [OHCI]) Subsystem: Orange Micro
Unknown device 8010".
-- 
Stefan Richter
-=====-=-=== =-== =-===
http://arcgraph.de/sr/



