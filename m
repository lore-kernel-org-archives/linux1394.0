Date: Sat, 28 Mar 2009 01:06:33 -0300
From: Mauro Carvalho Chehab <mchehab@infradead.org>
Subject: Re: [git pull] FireWire updates post 2.6.29
Message-ID: <20090328010633.56c10696@pedra.chehab.org>
In-Reply-To: <tkrat.09e279b9fad0fd3c@s5r6.in-berlin.de>
References: <tkrat.09e279b9fad0fd3c@s5r6.in-berlin.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux1394-devel@lists.sourceforge.net, Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org

On Sat, 28 Mar 2009 01:11:20 +0100 (CET)
Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:

> Linus, please pull from the for-linus branch at
> 
>     git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394-2.6.git for-linus
> 
> to receive the following IEEE 1394/ FireWire subsystem updates.
> Most of it are feature additions to firewire-core for userspace drivers
> (via libdc1394 and libraw1394), some also for in-kernel drivers.  Much
> of it has been written already last year and went into -next early this
> year, slightly too late for 2.6.29. Userspace code which uses the
> features went over the respective mailinglists and should appear in
> libdc1394 and libraw1394 soon.  Also included:  Two recent dvb/firewire
> fixes; Mauro has been informed.
> 
>  drivers/media/dvb/firewire/firedtv-avc.c |   10 +-

For the V4L/DVB changes:

Acked-by: Mauro Carvalho Chehab <mchehab@redhat.com>



Cheers,
Mauro



