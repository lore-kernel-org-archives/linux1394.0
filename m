Message-ID: <46895400.2000507@s5r6.in-berlin.de>
Date: Mon, 02 Jul 2007 21:37:36 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/3] firewire: fw-sbp2: fix DMA mapping of S/G tables
References: <tkrat.11d404574f2001db@s5r6.in-berlin.de>	
	<tkrat.87247da8690c22ca@s5r6.in-berlin.de>	
	<tkrat.51eb2a48e3ce9160@s5r6.in-berlin.de>	
	<tkrat.7a0fa2c90cfa2e24@s5r6.in-berlin.de>	
	<tkrat.76d1f7df2f7be3a5@s5r6.in-berlin.de>	
	<tkrat.c9f96a72ece6dd9d@s5r6.in-berlin.de>	
	<59ad55d30707020940p14f6c7f9mcff6ce6440951a6f@mail.gmail.com>	
	<46893D66.1090001@s5r6.in-berlin.de>	
	<tkrat.baf05b9df4958a6a@s5r6.in-berlin.de>	
	<tkrat.ce43b4ad05ad16b7@s5r6.in-berlin.de>
	<59ad55d30707021229k7fa94185j25adb7adbcb22fe0@mail.gmail.com>
In-Reply-To: <59ad55d30707021229k7fa94185j25adb7adbcb22fe0@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> ... we should just byteswap on the fly as we fill out the page table
> (and the other parts of the orbs) instead of this after-the-fact
> swapping.  That will allow us to annotate the page table and orb
> fields as __be32 too.

Yes, I too remembered that when I wrote the other patches on Saturday
but I didn't get to it yet. :-)
-- 
Stefan Richter
-=====-=-=== -=== ---=-
http://arcgraph.de/sr/



