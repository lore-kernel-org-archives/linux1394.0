Subject: Re: Incremental Bus Scan
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <3F7765DB.1010801@bitplanet.net>
References: <3F7765DB.1010801@bitplanet.net>
Message-Id: <1064798102.3556.123.camel@dell>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Sep 28 18:31:02 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

Kristian,
Sounds like an interesting idea.  However, I do have a couple questions
and thoughts that I want to bring up.

- When comparing topologies, how do you handle changes in the root
node?  If a single device is added to a bus with several nodes, the root
node should stay the same, but if 2 buses with multiple nodes are
joined, some devices will experience a root node change.  One
possibility is to ignore the parent/child distinction of connected ports
and build a kind of virtual node tree with the local node as the root. 
That way the topology comparisons will be immune to root node changes.

- What about when a bus reset is the result of a node's ConfigROM
changing?

- What about multiple causes of bus resets (admittedly rare), like a
ConfigROM change and hot plug event?

- IEEE 1394a-2000 introduced the generation field in the bus info block
of the ConfigROM.  This can be used to determine if the rest of the
ConfigROM needs to be read again due to a change or if it is the same as
before the bus reset.

I think that at a minimum, the bus info block of each node will need to
be read after each bus reset just to be certain that the ConfigROMs have
not changed.

These are just a couple thoughts that came to my mind.  I think overall,
what you propose will be an improvement in more that one area.

Steve Kinneberg


On Sun, 2003-09-28 at 15:51, Kristian H��gsberg wrote:
> Hi all,
> 
> I would like to introduce the incremental bus scan algorithm to you. The 
> general idea of this technique is to use the self IDs to deduce changes 
> in topoplogy and node IDs after bus resets, without re-reading GUIDs 
> from the other node.  The effect is that we eliminate all bus traffic 
> after bus reset, except for probing newly attached nodes.  By separating 
> the node ID update from the device discovery, the discovery becomes more 
> robust and we can defer it a few seconds so that things settle down.
> 
> I have described the technique in more detail here
> 
> 	http://bitplanet.net/bus-scan
> 
> and there is a userspace demo-program that you can download. The program 
> is under the same BSD-license as the csr1212 files - I think it was a 
> nice idea to put the csr1212 files under that license so I did the same 
> with this example code.
> 
> The next step for me is to integrate this with the Linux 1394 drivers. 
> This will mean big changes to core parts of the stack - all the self ID 
> handling and speed map calculation in ieee1394_core.c will be replaced, 
> and the lower parts of the nodemgr must be rewritten.  The new, shiny 
> sysfs integration (which is pretty cool!) will be untouched, as will 
> upper and lower level drivers.  I suggest that this work takes place on 
> a branch, and then we merge it into trunk once it is sufficiently mature.
> 
> Once in place, the data structure created by the algorithm, will allow 
> us to calculate proper 1394b speed maps, as well as max hop count, which 
> is used for gap count optimization.
> 
> Please tell me what you think,
> 
> Kristian
> 
> 
> 
> -------------------------------------------------------
> This sf.net email is sponsored by:ThinkGeek
> Welcome to geek heaven.
> http://thinkgeek.com/sf
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> 




