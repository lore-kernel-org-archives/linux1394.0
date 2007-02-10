Message-ID: <45CE2AE5.2070601@s5r6.in-berlin.de>
Date: Sat, 10 Feb 2007 21:28:21 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: fw_iso_buffer (was Re: [PATCH update] ieee1394: video1394: DMA
	fix)
References: <20070202183848640.00000003564@rodal>	
	<1170490150.19711.3.camel@PISCES.MIT.EDU>	
	<1170573008.26464.11.camel@PISCES.MIT.EDU>	
	<45C5A5C2.3000703@s5r6.in-berlin.de>	
	<1170606585.26464.24.camel@PISCES.MIT.EDU>	
	<tkrat.4018fc502b0b05aa@s5r6.in-berlin.de>	
	<1170724466.4212.6.camel@PISCES.MIT.EDU>	
	<45C8FBCE.3010404@s5r6.in-berlin.de>	
	<59ad55d30702090830r25561867i5403f5cc44a2f85b@mail.gmail.com>	
	<45CDBA1B.1090107@s5r6.in-berlin.de>
	<59ad55d30702101152k44bde0t46ab4f261d0d8a18@mail.gmail.com>
In-Reply-To: <59ad55d30702101152k44bde0t46ab4f261d0d8a18@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> Another thing was that I don't want to have
> to to dma_sync_sg_for_cpu for a megabyte sized fw_iso_buffer when I've
> only received a page or two of data, but I guess I can just pass the
> sg elements in question to that function.

It's probably one of those things that has to be coded in order to see
if it's worth it.
-- 
Stefan Richter
-=====-=-=== --=- -=-=-
http://arcgraph.de/sr/



