Date: Fri, 18 Apr 2008 00:33:26 +0200
From: Philippe De Muyter <phdm@localhost>
Subject: Re: [PATCH] ieee1394 : limit early node speed to host interface speed
Message-ID: <20080417223326.GA9743@frolo.macqel>
References: <20080410170425.GA12299@frolo.macqel>
	<47FE5110.2000901@s5r6.in-berlin.de>
	<20080410190809.GA20113@frolo.macqel>
	<tkrat.09dc30f97b321e60@s5r6.in-berlin.de>
	<20080410210902.GA20664@frolo.macqel>
	<20080411134119.GA27695@frolo.macqel>
	<20080411142759.GA30293@frolo.macqel>
	<4801D4FE.5030204@s5r6.in-berlin.de>
	<20080414153813.GA8148@frolo.macqel>
	<4805CB39.2030608@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <4805CB39.2030608@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Damien Douxchamps <ddouxcha@is.naist.jp>

On Wed, Apr 16, 2008 at 11:47:37AM +0200, Stefan Richter wrote:
> Philippe De Muyter wrote:
> > Furthermore, the node numbers there do
> > not match the ones given by gscanbus.  In my testcase, gscanbus gives
> > 3 for the host controller, 2 and 1 for the gof repeaters and 0 for the
> > iidc camera, while the kernel log below shows that S800 nodes have index
> > 2 and 3.
> 
> This would be normal and likely if for example
>   - repeaters (and maybe camera) were already powered and plugged
>     together,
>   - PC was plugged in,
>   - then not the PC but one node of the previously connected bunch
>     would most likely be root node (node with highest PHY ID),
>   - the IRM code of nodemgr would set the local node's root holdoff
>     flag and reset the bus because the repeater is probably not
>     cycle master capable.

Thanks for the detailed explanation.  So, in build_speed_map, it is
difficult to know which speed entry is the speed of the host node.

Now regarding the loop :
        /* fix up direct children count to total children count;
         * also fix up speedcaps for sibling and parent communication */
        for (i = 1; i < nodecount; i++) {
                for (j = cldcnt[i], n = i - 1; j > 0; j--) {
                        cldcnt[i] += cldcnt[n];
                        speedcap[n] = min(speedcap[n], speedcap[i]);
                        n -= cldcnt[n] + 1;
                }
        }

This loop makes assumptions on which node is the child of another
one based on the place of each node in the array.
This loop seems ok to transform direct children count into total children
count on the assumption that the host node has the entry 'nodecount - 1',
just as that appears in gscanbus output, and that children nodes appear
earlier in the array that parent nodes.

But with the same assumption, the loop should run from the end to
the beginning to apply the speed limitation of the parent to the
children :(.  It should even be recursive, imho, because one
node can have many (more than one) children.  So for speed limiting,
as it is written, it is clearly wrong.

Philippe



