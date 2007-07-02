Message-ID: <4689565A.60301@s5r6.in-berlin.de>
Date: Mon, 02 Jul 2007 21:47:38 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2/3] firewire: fw-sbp2: fix DMA mapping of command ORBs
References: <tkrat.11d404574f2001db@s5r6.in-berlin.de>	
	<tkrat.51eb2a48e3ce9160@s5r6.in-berlin.de>	
	<tkrat.7a0fa2c90cfa2e24@s5r6.in-berlin.de>	
	<tkrat.76d1f7df2f7be3a5@s5r6.in-berlin.de>	
	<tkrat.c9f96a72ece6dd9d@s5r6.in-berlin.de>	
	<59ad55d30707020940p14f6c7f9mcff6ce6440951a6f@mail.gmail.com>	
	<46893D66.1090001@s5r6.in-berlin.de>	
	<tkrat.baf05b9df4958a6a@s5r6.in-berlin.de>	
	<tkrat.ce43b4ad05ad16b7@s5r6.in-berlin.de>	
	<tkrat.5c38ec97e70c4011@s5r6.in-berlin.de>
	<59ad55d30707021233q3492566eg5ace8bba0d7b9069@mail.gmail.com>
In-Reply-To: <59ad55d30707021233q3492566eg5ace8bba0d7b9069@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> I want to do a debug mode for DMA mapping that always
> creates bounce buffers and does a memcpy back and forth on sync.

Do it generically for i386 and I'm sure there will be some discoveries
all over linux/drivers/. :-)

As you surely noticed, some currently used EM64T machines are
comparatively low-cost machines which already require DMA bounce buffers
when moderately equipped with RAM, and this prompted some fixes in the
old 1394 drivers not long ago.
-- 
Stefan Richter
-=====-=-=== -=== ---=-
http://arcgraph.de/sr/



