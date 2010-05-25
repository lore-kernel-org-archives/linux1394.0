Date: Tue, 25 May 2010 15:32:44 -0700
From: Andrew Morton <akpm@linux-foundation.org>
Subject: Re: [PATCH 12/27] drivers/ieee1394: Use memdup_user
Message-Id: <20100525153244.73069b6a.akpm@linux-foundation.org>
In-Reply-To: <4BF7A31B.2040302@s5r6.in-berlin.de>
References: <Pine.LNX.4.64.1005221021460.13021@ask.diku.dk>
	<4BF7A31B.2040302@s5r6.in-berlin.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: kernel-janitors@vger.kernel.org, linux1394-devel@lists.sourceforge.net, Julia Lawall <julia@diku.dk>, linux-kernel@vger.kernel.org

On Sat, 22 May 2010 11:25:47 +0200
Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:

> Julia Lawall wrote:
> > Use memdup_user when user data is immediately copied into the
> > allocated region.
> 
> Looks nice.  We won't apply janitorial updates to drivers/ieee1394
> anymore though, since it is made obsolete by drivers/firewire and to be
> removed sooner than later.  (I will post a proposed removal schedule
> today to make this better known.)

I don't see much point in declaring a moratorium against
drivers/ieee1394.  Perhaps that removal will never happen.  Perhaps
third parties will find reason to revert that removal and to continue
to maintain drivers/ieee1394.  Perhaps people will take code snippets
from drivers/ieee1394 and will move them into drivers/firewire.

The bottom line is that the patch improves the code.  And there ain't
nothing wrong with having better code.




