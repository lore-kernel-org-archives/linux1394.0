Message-Id: <200403130838.i2D8cbKB022319@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Nosy status
In-Reply-To: <4052517E.3080902@controlnet.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Mar 13 00:39:14 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: mknecht@controlnet.com
Cc: linux1394-devel@lists.sourceforge.net

On 12 Mar, Mark Knecht wrote:
>   48687  self id: phy_id=00, link active, gap_count=63, speed=S400
>   48707  self id: phy_id=01, link not active, gap_count=63, speed=S400
>   48726  self id: phy_id=02, link active, gap_count=63, speed=S400, initiator
>   48745  self id: phy_id=03, link not active, gap_count=63, speed=S400
>   48765  extended self id: phy_id=03, seq=0
>   48786  self id: phy_id=04, link active, gap_count=63, speed=S400, irm contender

Note the two nodes with inactive link. One might be a hub, the
other the nonfunctional drive. Either a link-on phy packet might
bring it online, e.g. sent by 1394commander,
http://www.ict.tuwien.ac.at/ieee1394/opensource.html
or the device is lying and the link flag in the selfID can be
ignored.
http://sourceforge.net/tracker/index.php?func=detail&aid=653806&group_id=2252&atid=352252
-- 
Stefan Richter
-=====-=-=-- --== -==-=
http://arcgraph.de/sr/




