Message-ID: <3DADBE66.9050106@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: UPDATE: Per node tlabel's now implemented
References: <20021014125955.GA1493@phunnypharm.org> <20021014231928.GA8873@infernal.debian.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 16 12:31:10 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Andreas Bombe wrote:
> Why actually have the tlabel pool linked to nodemgr?  These labels don't
> survive a bus reset anyway.

I also do not think, that it is necessary to couple the tlabel pool to 
the node manager. I think, it would be a much more straight forward 
approach to add an array of 63 tpools (one for each possible node) to 
struct hpsb_host and remove it from struct node_entry.
So I would change the line
	struct hpsb_tlabel_pool tpool;
in host.h to:
	struct hpsb_tlabel_pool tpool[63];

I know, that this will waste some memory, because there are ususlly less 
than 63 nodes, but that is not very much and it would be much simpler, 
not involve the node manager and avoid the problem of not finding a node 
in the node manager.

Another drawback of the node manager apprach is:
Up to now it is possible to disable the node manager using the 
disable_nodemgr module parameter. I always use this option, because I do 
not need the node manager (it causes unnecessary network traffic in my 
network after bus resets) and it often crashed my machine (ok, maybe it 
became more stable meanwhile; I did not test it for a very long time).
And I think, it is good, that it is optional (maybe it would be cleaner 
to put it into a separate module, than disabling a part of the ieee_core 
module using a module parameter; but that is another issue), since many 
people do not need it.
Anyway; if we couple the node manager with the management of very 
central resources like tlables, it would in fact be no more optional.

So my message is: Manage tlabels in the core and do not involve optional 
parts of the driver (at least, if it is that easy to avoid it)!

Manfred




