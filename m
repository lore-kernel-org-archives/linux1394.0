Message-ID: <3DB02ABA.4030302@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: UPDATE: Per node tlabel's now implemented
References: <20021014125955.GA1493@phunnypharm.org>	<20021014231928.GA8873@infernal.debian.net>	<3DADBE66.9050106@ict.tuwien.ac.at> <m3iszzvmkf.fsf@DK300KRH.bang-olufsen.dk>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 18 08:38:02 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian Hogsberg <hogsberg@users.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net

Kristian Hogsberg wrote:
> I think it depends on what your vision of where the linux 1394 stack
> should go and what it should do.  If you're using linux for 1394
> development, e.g. AV/C or HAVi device prototyping or whatnot, sure,
> the nodemgr is in the way, and all you need is direct access to the
> bus.  While this type of use shold be possible [1], I think the stack
> should (per default) auto-load drivers (hotplug), provide the
> node_entry interface used by sbp2, and eventually integrate with the
> device model, so that the 1394 stack lines up with the rest of the
> subsystems.  And the extra node traffic can be eliminated if you
> analyze the self IDs and compare them to previous generations self IDs
> (aka incremental bus scan).

I completely aggree.

> [1] Which means I agree with your tpool[63] array approach.

fine.

> We could
> also have node entry pointers here so we could do the node ID -> node
> entry lookop in constant time, instead of looping through all node

We could, but I think, it would be better to add an array (struct 
node_entry*[63]) to nodemgr.h. I think for the sake of modularity that 
pointers should be stored in the nodemgr rather than in the core.
Maybe it would also be possible to store the node entries in an array 
(index=node ID) rather than in in linked list.

> entries every time we send a packet.  On another note, if you want to
> be 1394a compliant without the nodemgr, you need some other way to know
> the link speed of the device you're talking to... not that we support
> this now...

good remark. Did not think about that yet. The application would have to 
read that link speed from the bus info block itself once after a bus reset.

Manfred




