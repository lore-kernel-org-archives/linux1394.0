From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: 2.6.0-test7 nforce2 ipod problem
Message-ID: <NDBBLGIKBJENLAMOLFHGEENLDJAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <NDBBLGIKBJENLAMOLFHGMENIDJAB.mknecht@controlnet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 28 09:03:13 2003
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

>
> Andrew - can you tell who's Phy is on this motherboard? I'm
> assuming that nVidea did not integrate the Phy into their chipset
> and are using some external Phy?

Andrew,
   We should probably double check some data. I'm looking at purchasing the
Asus A7N8X Deluxe motherboard, which uses the nForce2 chipset. According to
the NewEgg spec sheet on this motherboard it uses the 'MCP-T' integrated
OHCI controller  with a  Realtek Phy, chip number 8801B.

http://www.realtek.com.tw/products/products1-2.aspx?modelid=23

What motherboard and Phy are you using?

This page identified a problem with a Sony camera and this board. nVidea
released a patch called 1394_filter. Not a real good sign.

http://www.techspot.com/vb/showthread/t-7934.html

If your system uses the Realtek Phy, then I'm tempted to look for a
different motherboard solution. Any system I build will be dual-boot, so I
can easily compare Windows and Linux operation (misoperation?) but I'd
rather not have problems.

- Mark





