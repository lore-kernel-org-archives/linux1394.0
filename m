Subject: Re: Cycle master patch
References: <LCEIIHMNDMMNBIKJGOEKIEDJDEAA.mattp@lsil.com>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <LCEIIHMNDMMNBIKJGOEKIEDJDEAA.mattp@lsil.com>
Message-ID: <m31y6cf21q.fsf@localhost.localdomain>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 27 04:25:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matt Pujol <mattp@lsil.com>
Cc: Manfred Weihs <weihs@ict.tuwien.ac.at>, Kristian Hogsberg <hogsberg@users.sourceforge.net>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

"Matt Pujol" <mattp@lsil.com> writes:

> Hi,
> 
> Typing "PCILynx" in the search field at www.ti.com yields
> http://focus.ti.com/docs/sitesearch/sitesearch.jhtml?site=sc&searchScope=tex
> as+instruments&query=pcilynx.

True, the functional specification comes up on the results page... I'm
pretty sure I did this though, and I only found product overview
pages, where the spec was mentioned, but not available.

> It's just about everything you'd ever want to know about PCILynx.
> 
> The reason for OHCI was somewhat political and somewhat technical.  I'm not
> sure I'd refer to OHCI as technically inferior, just different.  And while I
> won't recall the exchange that Mr. Pirker and I had here a couple of years
> ago (you can read it in the archive), I do understand the concerns of
> content owners over spoofing and snooping (the real reason you can't snoop
> on OHCI).  Then there's always the fact that Microsoft didn't really like
> having to support Pele and PCILynx.

I didn't find the thread you're referring to, but did browse the
archives a bit - it was a bit discouraging to see that we're still
discussing the same things we were two years ago: bus reset issues,
cardbus problems, proper ip1394 compliance, wether raw1394 iso
transmit works...

> If you really want to make a decent bus analyzer, you really have to shell
> out the bucks for a custom link architecture.

Could you elaborate on this?  Do you mean a dedicated hardware
solution like the firesnooper?  Are you saying you cant build a decent
pcilynx based bus analyzer, if so, why?  I'm using the firesnooper on
an almost daily basis, and it's a wonderful tool.  I've also used a
commercial pcilynx based bus analyzer, and while its interface wasn't
so polished (a bit buggy actually), it had the basic snooping
functionality and could be sufficient in many cases.

Kristian




