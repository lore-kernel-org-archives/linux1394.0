From: Andrew Morton <akpm@osdl.org>
Subject: Re: dv1394 ioctl retval fix
Message-Id: <20050226221751.118b4d86.akpm@osdl.org>
In-Reply-To: <1109474931.4764.0.camel@kino.dennedy.org>
References: <20050226155536.5749d142.akpm@osdl.org>
	<1109474931.4764.0.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 26 22:20:27 2005
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, ak@muc.de

Dan Dennedy <dan@dennedy.org> wrote:
>
> On Sat, 2005-02-26 at 15:55 -0800, Andrew Morton wrote:
> > Guys, can I have a quick ack on this one for 2.6.11?
> > Fix a partial conversion to unlocked_ioctl().
> > 
> > drivers/ieee1394/dv1394.c: In function `handle_dv1394_init':
> > drivers/ieee1394/dv1394.c:2529: warning: comparison of distinct pointer types lacks a cast
> > drivers/ieee1394/dv1394.c: In function `handle_dv1394_get_status':
> > drivers/ieee1394/dv1394.c:2559: warning: comparison of distinct pointer types lacks a cast
> > drivers/ieee1394/dv1394.c: In function `dv1394_compat_ioctl':
> > drivers/ieee1394/dv1394.c:2593: warning: unused variable `err'
> > 
> > 
> > Signed-off-by: Andrew Morton <akpm@osdl.org>
> > ---
> > 
> >  25-akpm/drivers/ieee1394/dv1394.c |   11 ++++-------
> >  1 files changed, 4 insertions(+), 7 deletions(-)
> > 
> > diff -puN drivers/ieee1394/dv1394.c~dv1394-ioctl-retval-fix drivers/ieee1394/dv1394.c
> 
> Tested. Works fine and committed to our repo.

I think I'll scoot this into 2.6.11, actually.  It's not just a matter of a
nasty warning: whatever those comparisons are supposed to be doing, it
isn't working at present.

OK?



