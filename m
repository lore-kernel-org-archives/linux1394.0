Subject: Re: PATCH: gasp-666
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20021116164015.GJ522@phunnypharm.org>
References: <1037324300.2506.3470.camel@stevek> 
	<20021116164015.GJ522@phunnypharm.org>
Message-Id: <1037641060.5309.26.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 18 09:39:02 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Sat, 2002-11-16 at 08:40, Ben Collins wrote:
> On Thu, Nov 14, 2002 at 05:38:20PM -0800, Steve Kinneberg wrote:
> > All,
> > Attached is a patch that brings the GASP support in the gasp branch in
> > svn up-to-date with what is currently in svn/trunk.  This patch is
> > against the trunk branch revision 666.  The eth1394 driver in this patch
> > should now work with big-endian machines.
> 
> Ok, I was going to merge this patch into a branch, but it has way too
> many problems. I pointed out a few bugs to you, but here's the main pain
> behind my decision not to put this even into a branch:
> 
> 1) A lot of the changes should be seperate patches. The packet_swab()
> change, hpsb_lock64 and a few other things are a good example. In fact,
> I am merging some of your changes seperately, because they are generally
> good by themselves.

That's fine.  Next time, I'll separate the patches out into bug fixes
and various functional groups.

> 
> 2) The endian handling in csr.c for the channels_available_{hi,lo} is
> all wrong. You are assuming LE in a lot of places. The csr structure
> should store things in host cpu byte-order. You are intentionally
> storing some bits as big-endian, byte-swapped as if it was on a
> little-endian machine.
> 
> One thing is that 0xfffffffe just can't be considered bit 31, no
> matter what byte order...it would either be 0xefffffff as native
> byte-ordering or 0xffffffef for swapped order. Either way, I'm pretty
> sure there's something wrong here.

I'll let my previous message stand here.

> 
> 3. The other thing that was plucking my nerves is the 8 spaces for an
> indent, instead of one tab. Please follow that. Using 32bytes of spaces
> for what should be 4bytes of tabs is a real pet peeve of mine :)

Funny, I always hated tabs because I've had too many bad experiences
with them causing code formatting problems.  But, I'll see what I can do
to convert indentation space to tabs.

> 
> Let me merge some of your changes into the trunk, and please resubmit
> your patch against that, and also make the changes I've noted. I really
> need fro yout to look over the byteorder handling of the
> channels_available_{hi,lo} fields you've added.

I'll try to spend what time I can looking at csr.c, but I am getting
pulled away from this yet again. :(


-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




