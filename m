From: Ben Collins <bcollins@debian.org>
Subject: Re: Cycle master patch
Message-ID: <20021024012510.GA25518@phunnypharm.org>
References: <20021023233630.GN536@phunnypharm.org> <002301c27af3$9bd319e0$2b416b82@ai.sri.com> <20021024003606.GO536@phunnypharm.org> <1035421089.13377.55.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1035421089.13377.55.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 23 18:26:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Kurt Konolige <konolige@AI.SRI.COM>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Wed, Oct 23, 2002 at 08:58:08PM -0400, Dan Dennedy wrote:
> On Wed, 2002-10-23 at 20:36, Ben Collins wrote:
> > 
> > Thanks, now I just need some feedback from ppl who can test it.
> > Especially someone who has a pcilynx card.
> 
> It is beginning to become a real problem with a lack of pcilynx
> developers and testers. The rawiso work will be held up as well. I have
> seen Dan Maas mention a number of times the need for someone with a
> pcilynx to help. It never used to be a problem when Andreas Bombe was
> active because he was primarily (solely?) a pcilynx user. I would rather
> not propose dropping support for it, but for planning purposes, how long
> do you think we should wait before saying that it clearly holds back
> progress? I would say that if the rawiso API is completely finished,
> polished, has user space support and still no pcilynx support, then we
> need to re-examine the issue.
> 
> I will give a crack at testing this patch on ohci. If it works but we
> don't get any pcilynx feedback and you are not comfortable with it in
> the trunk, then I propose we add it to the currently ohci-exclusive
> rawiso branch.

I agree. In all honesty, I haven't seen much sign of pcilynx users
anyway. I'm not sure it even works on non-i386 either.

Either way, this patch needs a good testing. It seems to me to still be
patching around things instead of doing it properly and maybe that's
something I need to add to the todo instead of expect it out of this
patch.

One thing that the pcilynx gave us was a way to make sure we weren't
becoming too dependent on ohci. That's one thing I don't want to do.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



