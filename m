From: Andreas Bombe <bombe@informatik.tu-muenchen.de>
Subject: Re: RFC: raw1394 change
Message-ID: <20021014232148.GB8873@infernal.debian.net>
References: <20021013154126.GD567@phunnypharm.org> <m3k7kmnndm.fsf@localhost.localdomain> <20021013210216.GA1002@phunnypharm.org> <m3vg46c99b.fsf@DK300KRH.bang-olufsen.dk> <20021014031353.GA979@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20021014031353.GA979@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 14 16:23:03 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Kristian Hogsberg <hogsberg@users.sourceforge.net>, linux1394-devel@lists.sourceforge.net

On Sun, Oct 13, 2002 at 11:13:53PM -0400, Ben Collins wrote:
> > > That doesn't allow for multiple callbacks though.
> > 
> > No, but a few lines further down I write:
> > 
> >   There never is more than one callback queued and I cant see we will
> >   ever need that option.  So instead of adding more compatibility
> >   code, we use the simplest solution.  I realize this suggestion comes
> >   a bit late now that you've coded it all up...
> > 
> > I think the hpsb_packet struct is a bit overdesigned at that point,
> > and time has showed that we dont use the possibility of queueing
> > multiple callbacks.
> 
> Yeah, I saw that after I wrote the rest of it. Looks like a good idea
> then.

I don't remember what the possibility for multiple callbacks was for,
but if noone needs it killing it is just fine.

-- 
Andreas Bombe <bombe@informatik.tu-muenchen.de>    DSA key 0x04880A44



