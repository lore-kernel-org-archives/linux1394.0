Message-ID: <4805CB39.2030608@s5r6.in-berlin.de>
Date: Wed, 16 Apr 2008 11:47:37 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ieee1394 : limit early node speed to host interface	speed
References: <tkrat.4799e8f0658b612c@s5r6.in-berlin.de>
	<20080327225455.GB28363@frolo.macqel>
	<20080410170425.GA12299@frolo.macqel>
	<47FE5110.2000901@s5r6.in-berlin.de>
	<20080410190809.GA20113@frolo.macqel>
	<tkrat.09dc30f97b321e60@s5r6.in-berlin.de>
	<20080410210902.GA20664@frolo.macqel>
	<20080411134119.GA27695@frolo.macqel>
	<20080411142759.GA30293@frolo.macqel>
	<4801D4FE.5030204@s5r6.in-berlin.de>
	<20080414153813.GA8148@frolo.macqel>
In-Reply-To: <20080414153813.GA8148@frolo.macqel>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe De Muyter <phdm@localhost>
Cc: linux1394-devel@lists.sourceforge.net, Damien Douxchamps <ddouxcha@is.naist.jp>

Philippe De Muyter wrote:
> Furthermore, the node numbers there do
> not match the ones given by gscanbus.  In my testcase, gscanbus gives
> 3 for the host controller, 2 and 1 for the gof repeaters and 0 for the
> iidc camera, while the kernel log below shows that S800 nodes have index
> 2 and 3.

This would be normal and likely if for example
  - repeaters (and maybe camera) were already powered and plugged
    together,
  - PC was plugged in,
  - then not the PC but one node of the previously connected bunch
    would most likely be root node (node with highest PHY ID),
  - the IRM code of nodemgr would set the local node's root holdoff
    flag and reset the bus because the repeater is probably not
    cycle master capable.

(gscanbus reads the topology map CSRs of the local node to determine PHY
IDs and the other self ID information.  It would then go on to attempt
to read the config ROM of each node --- I don't know if only from nodes
with "link active" bit in the self ID --- and would of course be
affected by the bug if it tried to access a node whose ieee1394_core
internal speed was bigger than the local link layer controller's speed.)
-- 
Stefan Richter
-=====-==--- -=-- -==-=
http://arcgraph.de/sr/



