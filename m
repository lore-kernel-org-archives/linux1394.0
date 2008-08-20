Date: Wed, 20 Aug 2008 13:11:06 -0700
From: Greg KH <greg@kroah.com>
Subject: Re: new driver staged in linux1394-2.6.git
Message-ID: <20080820201106.GC10526@kroah.com>
References: <tkrat.51b6249bb700fa85@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <tkrat.51b6249bb700fa85@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: v4l-dvb-maintainer@linuxtv.org, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Wed, Aug 20, 2008 at 12:27:40AM +0200, Stefan Richter wrote:
> Hi all,
> 
> just to keep people informed what's in the works:  There are now two new
> branches in the linux1394 git repo,
> 
>     git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394-2.6.git firedtv
>     git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394-2.6.git firedtv-2.6.27
> 
> This is for preparation of the firesat driver (to be renamed to firedtv
> to better match the corresponding device names) for mainline submission.
> I have harvested the respective patches from Greg KH's staging tree and
> added two further updates; more to be added soon.

Very nice, thanks for picking this up.

Should I drop it from my -staging tree now so that people know to work
off of your version?  This assumes that it will not be dropped by you :)

thanks,

greg k-h



