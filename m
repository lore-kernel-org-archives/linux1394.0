From: Ben Collins <bcollins@debian.org>
Subject: Re: UPDATE: Per node tlabel's now implemented
Message-ID: <20021018170428.GB540@phunnypharm.org>
References: <20021018155638.GX540@phunnypharm.org> <m31y6nfzog.fsf@DK300KRH.bang-olufsen.dk>
Mime-Version: 1.0
In-Reply-To: <m31y6nfzog.fsf@DK300KRH.bang-olufsen.dk>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 18 10:05:05 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian Hogsberg <hogsberg@users.sourceforge.net>
Cc: Manfred Weihs <weihs@ict.tuwien.ac.at>, linux1394-devel@lists.sourceforge.net

On Fri, Oct 18, 2002 at 07:02:23PM +0200, Kristian Hogsberg wrote:
> Ben Collins <bcollins@debian.org> writes:
> 
> > > 
> > > >[1] Which means I agree with your tpool[63] array approach.
> > > 
> > > fine.
> > > 
> > > >We could
> > > >also have node entry pointers here so we could do the node ID -> node
> > > >entry lookop in constant time, instead of looping through all node
> > 
> > How about this. a tpool[63], and when each node_entry is created, we do:
> > 
> > 	ne->tpool = &tpool[nodeid];
> > 
> > That seems the best approach to me.
> > 
> > 
> > I'm wondering if we should do any tlabel cleanup on bus resets. Anyone?
> 
> When I first read your patch, I though it would be easier to just
> flush all tlabel on reset, but then we'ld have to discriminate in
> free_tlabel, something like:

I was thinking of just doing this on bus resets:

	sema_init(tpool, 0)

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



