Message-ID: <3DB04E7B.909@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: UPDATE: Per node tlabel's now implemented
References: <20021014125955.GA1493@phunnypharm.org> <20021014231928.GA8873@infernal.debian.net> <3DADBE66.9050106@ict.tuwien.ac.at> <m3iszzvmkf.fsf@DK300KRH.bang-olufsen.dk> <3DB02ABA.4030302@ict.tuwien.ac.at> <20021018155638.GX540@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 18 11:11:03 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

Ben Collins wrote:
> How about this. a tpool[63], and when each node_entry is created, we do:
> 
> 	ne->tpool = &tpool[nodeid];
> 
> That seems the best approach to me.

I have two remarks:
1) If you do that, it must be a
        ne->tpool = &host->tpool[nodeid & 0x3f]
The array must be associated with a host. Maybe you just omitted that 
for simplicity, but I just want to point out, that of course each host 
needs its own array of 63 tpools.
2) Of course you can add that pointer to the node entry structure, but I 
do not see any benefit. The node manager does not need direct access to 
the tlabel pool. The tlabels are managed using the functions 
hpsb_get_tlabel and hpsb_free_tlabel, and these functions need just the 
host pointer and the node id to do that; there is no need to interact 
with the node manager in some way.

> I'm wondering if we should do any tlabel cleanup on bus resets. Anyone?

I think, we need not do that. IIRC all pending transactions are 
cancelled on bus resets and during cancelling the tlabels should be 
freed automatically (I have no time now to check this in the code, but I 
think, that is the way it works). So there should be no need to 
explicitly free them, when a bus reset occurs.

Manfred




