From: Greg KH <greg@kroah.com>
Subject: Re: [2.6 patch] ieee1394_core.c: remove unneeded EXPORT_SYMBOL's
Message-ID: <20041221171702.GE1459@kroah.com>
References: <20041220015320.GO21288@stusta.de> <1103508610.3724.69.camel@kino.dennedy.org> <20041220022503.GT21288@stusta.de> <1103510535.1252.18.camel@krustophenia.net> <1103516870.3724.103.camel@kino.dennedy.org> <20041220225324.GY21288@stusta.de> <1103583486.1252.102.camel@krustophenia.net>
Mime-Version: 1.0
In-Reply-To: <1103583486.1252.102.camel@krustophenia.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec 21 09:19:00 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Lee Revell <rlrevell@joe-job.com>
Cc: Adrian Bunk <bunk@stusta.de>, Dan Dennedy <dan@dennedy.org>, Ben Collins <bcollins@debian.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, linux-kernel@vger.kernel.org

On Mon, Dec 20, 2004 at 05:58:06PM -0500, Lee Revell wrote:
> On Mon, 2004-12-20 at 23:53 +0100, Adrian Bunk wrote:
> > The solution is simple:
> > The vendor or services provider submits his driver for inclusion into 
> > the kernel which is the best solution for everyone.
> > 
> 
> What if the driver is under development and doesn't work yet?

Many drivers have been accepted into the kernel tree before they worked
properly :)

thanks,

greg k-h



