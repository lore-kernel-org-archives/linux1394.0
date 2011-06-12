Date: Sun, 12 Jun 2011 21:01:11 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: kernel Panic with 1394 ohci driver
Message-ID: <20110612210111.3e979131@stein>
In-Reply-To: <4DF4FF4F.4020607@bourrigaud.info>
References: <20110604002938.78c85881@stein> <20110604010625.1a37638e@stein>
	<4DEA697A.1090104@bourrigaud.info> <20110612145303.2099aa81@stein>
	<4DF4FF4F.4020607@bourrigaud.info>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Joel bourrigaud <joel@bourrigaud.info>, =?UTF-8?B?QmrDuHJu?= Forbord <bforbord@broadpark.no>
Cc: linux1394-devel@lists.sf.net

On Jun 12 Joel bourrigaud wrote:
> Hello these are information i get from command  line you gave me.
> 
> joel@pc-ubuntu ~ $ lspci -nn |grep -e"1394"
> 05:03.1 FireWire (IEEE 1394) [0c00]: Pinnacle Systems Inc. Device [11bd:0015]
> joel@pc-ubuntu ~ $
> 
> Is it good news or bad news for you ?

It is somewhat good news in the regard that the other report about
"Register access failure" which we got recently is about the very same
chip.  I.e. so far it seems only very specific hardware is affected.
http://marc.info/?l=linux1394-devel&m=130626533011925

How does the card look like?

With two FireWire ports near the top?
http://www.blujay.com/item/Pinnacle-Studio-movieboard-Plus-Callisto-Rev-7-0-9080000-3280225

Or two FireWire ports near the bottom?
http://www.tigerdirect.com/applications/SearchTools/item-details.asp?EdpNo=2485657&CatId=1425

Or only one FireWire connector at the bottom?
http://www.pinnaclesys.com/PublicSite/us/Products/Consumer+Products/Home+Video/Studio+Family/Studio+MovieBoard+version+12.htm
-- 
Stefan Richter
-=====-==-== -==- -==--
http://arcgraph.de/sr/

