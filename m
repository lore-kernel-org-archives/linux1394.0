From: Ben Collins <bcollins@debian.org>
Subject: Re: RFC: raw1394 change
Message-ID: <20021014031353.GA979@phunnypharm.org>
References: <20021013154126.GD567@phunnypharm.org> <m3k7kmnndm.fsf@localhost.localdomain> <20021013210216.GA1002@phunnypharm.org> <m3vg46c99b.fsf@DK300KRH.bang-olufsen.dk>
Mime-Version: 1.0
In-Reply-To: <m3vg46c99b.fsf@DK300KRH.bang-olufsen.dk>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 13 20:14:05 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian Hogsberg <hogsberg@users.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net

> > That doesn't allow for multiple callbacks though.
> 
> No, but a few lines further down I write:
> 
>   There never is more than one callback queued and I cant see we will
>   ever need that option.  So instead of adding more compatibility
>   code, we use the simplest solution.  I realize this suggestion comes
>   a bit late now that you've coded it all up...
> 
> I think the hpsb_packet struct is a bit overdesigned at that point,
> and time has showed that we dont use the possibility of queueing
> multiple callbacks.

Yeah, I saw that after I wrote the rest of it. Looks like a good idea
then. Actually, I even have code to get rid of sbp2 as a user of the
interface aswell.

I'll have this coded up tonight.


-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



