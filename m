From: Ben Collins <bcollins@debian.org>
Subject: Re: UPDATE: Per node tlabel's now implemented
Message-ID: <20021018155638.GX540@phunnypharm.org>
References: <20021014125955.GA1493@phunnypharm.org> <20021014231928.GA8873@infernal.debian.net> <3DADBE66.9050106@ict.tuwien.ac.at> <m3iszzvmkf.fsf@DK300KRH.bang-olufsen.dk> <3DB02ABA.4030302@ict.tuwien.ac.at>
Mime-Version: 1.0
In-Reply-To: <3DB02ABA.4030302@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 18 08:57:08 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Kristian Hogsberg <hogsberg@users.sourceforge.net>, linux1394-devel@lists.sourceforge.net

> 
> >[1] Which means I agree with your tpool[63] array approach.
> 
> fine.
> 
> >We could
> >also have node entry pointers here so we could do the node ID -> node
> >entry lookop in constant time, instead of looping through all node

How about this. a tpool[63], and when each node_entry is created, we do:

	ne->tpool = &tpool[nodeid];

That seems the best approach to me.


I'm wondering if we should do any tlabel cleanup on bus resets. Anyone?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



