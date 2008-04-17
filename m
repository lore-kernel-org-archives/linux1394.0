Message-ID: <4807D718.7030708@s5r6.in-berlin.de>
Date: Fri, 18 Apr 2008 01:02:48 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ieee1394 : limit early node speed to host interface	speed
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
	<20080417223326.GA9743@frolo.macqel>
In-Reply-To: <20080417223326.GA9743@frolo.macqel>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe De Muyter <phdm@localhost>
Cc: linux1394-devel@lists.sourceforge.net, Damien Douxchamps <ddouxcha@is.naist.jp>

Philippe De Muyter wrote:
> So, in build_speed_map, it is
> difficult to know which speed entry is the speed of the host node.

The local node's ID is known at that time.  It is host->node_id (minus 
the LOCAL_BUS part if we want the PHY ID instead of the node ID).

> Now regarding the loop :
>         /* fix up direct children count to total children count;
>          * also fix up speedcaps for sibling and parent communication */
>         for (i = 1; i < nodecount; i++) {
>                 for (j = cldcnt[i], n = i - 1; j > 0; j--) {
>                         cldcnt[i] += cldcnt[n];
>                         speedcap[n] = min(speedcap[n], speedcap[i]);
>                         n -= cldcnt[n] + 1;
>                 }
>         }
> 
> This loop makes assumptions on which node is the child of another
> one based on the place of each node in the array.
> This loop seems ok to transform direct children count into total children
> count on the assumption that the host node has the entry 'nodecount - 1',
> just as that appears in gscanbus output, and that children nodes appear
> earlier in the array that parent nodes.
> 
> But with the same assumption, the loop should run from the end to
> the beginning to apply the speed limitation of the parent to the
> children :(.  It should even be recursive, imho, because one
> node can have many (more than one) children.  So for speed limiting,
> as it is written, it is clearly wrong.

Child nodes always have a lower ID than their parent node.  They will 
appear earlier in the self ID buffer; it's just not too easy to say how 
far earlier.

And of course the local node is not necessarily the root node.

PS:
I just committed your patch to linux1394-2.6.git.  Thanks for looking 
into this.
-- 
Stefan Richter
-=====-==--- -=-- =--=-
http://arcgraph.de/sr/



