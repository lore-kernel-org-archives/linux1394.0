Subject: Re: UPDATE: Per node tlabel's now implemented
References: <20021018155638.GX540@phunnypharm.org>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <20021018155638.GX540@phunnypharm.org>
Message-ID: <m31y6nfzog.fsf@DK300KRH.bang-olufsen.dk>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 18 10:03:09 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Manfred Weihs <weihs@ict.tuwien.ac.at>, Kristian Hogsberg <hogsberg@users.sourceforge.net>, linux1394-devel@lists.sourceforge.net

Ben Collins <bcollins@debian.org> writes:

> > 
> > >[1] Which means I agree with your tpool[63] array approach.
> > 
> > fine.
> > 
> > >We could
> > >also have node entry pointers here so we could do the node ID -> node
> > >entry lookop in constant time, instead of looping through all node
> 
> How about this. a tpool[63], and when each node_entry is created, we do:
> 
> 	ne->tpool = &tpool[nodeid];
> 
> That seems the best approach to me.
> 
> 
> I'm wondering if we should do any tlabel cleanup on bus resets. Anyone?

When I first read your patch, I though it would be easier to just
flush all tlabel on reset, but then we'ld have to discriminate in
free_tlabel, something like:

        if (freed_on_abort)
                return;

        /* normal clean up */

so we wouldn't gain much from that.  Was that what you meant?

Kristian




