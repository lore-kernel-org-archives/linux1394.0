From: Adrian Bunk <bunk@stusta.de>
Subject: Re: [2.6 patch] ieee1394_core.c: remove unneeded EXPORT_SYMBOL's
Message-ID: <20041220230222.GA21288@stusta.de>
References: <20041220015320.GO21288@stusta.de> <1103508610.3724.69.camel@kino.dennedy.org> <20041220022503.GT21288@stusta.de> <1103510535.1252.18.camel@krustophenia.net> <1103516870.3724.103.camel@kino.dennedy.org> <20041220225324.GY21288@stusta.de> <1103583486.1252.102.camel@krustophenia.net>
Mime-Version: 1.0
In-Reply-To: <1103583486.1252.102.camel@krustophenia.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 20 15:03:02 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Lee Revell <rlrevell@joe-job.com>
Cc: Dan Dennedy <dan@dennedy.org>, Ben Collins <bcollins@debian.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, linux-kernel@vger.kernel.org

On Mon, Dec 20, 2004 at 05:58:06PM -0500, Lee Revell wrote:
> On Mon, 2004-12-20 at 23:53 +0100, Adrian Bunk wrote:
> > On Sun, Dec 19, 2004 at 11:27:50PM -0500, Dan Dennedy wrote:
> > > On Sun, 2004-12-19 at 21:42 -0500, Lee Revell wrote:
> > > > What do you tell a vendor who wants to write a driver for their device?
> > > > "OK, about half the functions you need are in the kernel, the other half
> > > > you have to port from this old kernel because we removed them.  Maybe we
> > > > will put them back if we really like your driver"?
> > > 
> > > While I think some of Adrian's points are valid, I am exercising caution
> > > because I am a new maintainer for linux1394 (although not new to the
> > > project in general). This is an interface version management issue IMHO.
> > > Adrian is not suggesting to remove the functions yet, but it is
> > > effectively the same thing to an outsider. A vendor or services provider
> > > would have to modify kernel source to let their driver work again, which
> > > is not technically challenging to kernel hackers, but frustrating
> > > situation to be in as a vendor or customer. It creates a mess in
> > > support, distribution, deployment, etc.
> > 
> > The solution is simple:
> > The vendor or services provider submits his driver for inclusion into 
> > the kernel which is the best solution for everyone.
> > 
> 
> What if the driver is under development and doesn't work yet?

For a driver developer, it shouldn't be a big problem to re-add an 
EXPORT_SYMBOL or even to undo an #if 0 of a currently unused function.

> Lee

cu
Adrian

-- 

       "Is there not promise of rain?" Ling Tan asked suddenly out
        of the darkness. There had been need of rain for many days.
       "Only a promise," Lao Er said.
                                       Pearl S. Buck - Dragon Seed




