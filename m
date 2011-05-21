Message-ID: <4DD7B374.7040907@infradead.org>
Date: Sat, 21 May 2011 09:43:32 -0300
From: Mauro Carvalho Chehab <mchehab@infradead.org>
MIME-Version: 1.0
Subject: Re: [git pull] FireWire updates post 2.6.39
References: <20110521120718.6a67029e@stein>
In-Reply-To: <20110521120718.6a67029e@stein>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Takashi Iwai <tiwai@suse.de>, linux-kernel@vger.kernel.org, Jaroslav Kysela <perex@perex.cz>, Andrew Morton <akpm@linux-foundation.org>, linux1394-devel@lists.sourceforge.net, Linus Torvalds <torvalds@linux-foundation.org>

Em 21-05-2011 07:07, Stefan Richter escreveu:
> Linus, please pull from the for-linus branch at
> 
>     git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394-2.6.git for-linus
> 
> to receive the following updates for the IEEE 1394 (FireWire) subsystem.
> They contain small fixes and some optimizations, e.g. to CPU utilization
> during isochronous I/O.
> 
> The changes in {drivers/media/dvb,sound}/firewire/ have been Cc'd to
> linux-media and alsa-devel but I did not request explicit Acks.  There
> are no conflicts yet and are unlikely to arise during the merge window.
> 

>  drivers/media/dvb/firewire/firedtv-avc.c |   15 +------
>  drivers/media/dvb/firewire/firedtv-fw.c  |    1 +

The changes on the above dvb stuff are due to the API changes and looks fine
for me.

Acked-by: Mauro Carvalho Chehab <mchehab@redhat.com>



