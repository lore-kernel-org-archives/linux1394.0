Message-ID: <40082C26.7020205@key.net>
From: Travis Griggs <tgriggs@key.net>
MIME-Version: 1.0
Subject: Re: libraw1394 config rom update patches - take 2
References: <1064340728.6656.94.camel@stevek.acms.com> <1065460474.19790.7.camel@stevek.sncorp.intranet.com> <3F89B84B.9070606@ict.tuwien.ac.at> <1066322810.9964.4431.camel@stevek.sncorp.intranet.com> <20040114141226.GD507@phunnypharm.org> <1074098332.6574.287.camel@stevek.sncorp.intranet.com> <20040114154412.GN507@phunnypharm.org> <1074100987.6574.327.camel@stevek.sncorp.intranet.com> <20040114172907.GA486@phunnypharm.org> <1074194052.6574.352.camel@stevek.sncorp.intranet.com>
In-Reply-To: <1074194052.6574.352.camel@stevek.sncorp.intranet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 16 10:45:03 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

Steve Kinneberg wrote:
> On Wed, 2004-01-14 at 09:29, Ben Collins wrote:
>  > On Wed, Jan 14, 2004 at 09:23:07AM -0800, Steve Kinneberg wrote:
>  > > On Wed, 2004-01-14 at 07:44, Ben Collins wrote:
>  > > > On Wed, Jan 14, 2004 at 08:38:53AM -0800, Steve Kinneberg wrote:
>  > > > > On Wed, 2004-01-14 at 06:12, Ben Collins wrote:
>  > > > > > Was this last patch still good? If so, I am going to apply it 
> today.
>  > > > >
>  > > > > I'm not entirely sure at this point.  The libraw1394 patch 
> should be
>  > > > > really close.  The kernel side patch may need a few fixes (and 
> only
>  > > > > applies to the config-rom branch).  If you commit the 
> libraw1394 patch,
>  > > > > you'll probably want to at least make a stub in the kernel 
> raw1394.c.  I
>  > > > > seem to recall trying the case where libraw1394 was updated and 
> the
>  > > > > kernel was not and getting unexpected results.
>  > > >
>  > > > Ok. Speaking of config-rom, how's the branch looking at this 
> point? I
>  > > > want to start merging branches into trunk soon.
>  > >
>  > > Actually, I have a few pending changes that I need to clean up that 
> need
>  > > to go in there:  the per host allocation, raw1394 configrom update, 
> and
>  > > changes to the nodemgr to use csr1212.  I don't really have those
>  > > changes separated out from each other.  I'll try to work on that 
> tonight
>  > > after work so that I can commit them in the morning.
>  >
>  > In addition, it needs to be forward ported to trunk. That's probably the
>  > biggest pain in the ass. I can do that after you get things in there. We
>  > can leave that branch around for awhile so folks can use it for 2.4 if
>  > they need to.
> 
> Everything that I've had pending has been committed to the
> config-rom-2.4 branch.  The raw1394 change should probably fit into
> trunk without too much trouble.  The nodemgr change may be more
> "interesting".  Both will require the csr1212 modules to be put in trunk
> as well.

I've only been loosely watching this thread. What will these changes do 
for me the application programmer? Anything?

-- 
Travis Griggs
Objologist
Key Technology
"Only two things are infinite, the universe and human stupidity, and I'm 
not sure about the former." - Albert Einstein



