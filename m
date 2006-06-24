Subject: Re: [PATCH] ieee1394: dv1394: sem2mutex conversion
From: Arjan van de Ven <arjan@infradead.org>
In-Reply-To: <tkrat.7092f9b969592375@s5r6.in-berlin.de>
References: <tkrat.7092f9b969592375@s5r6.in-berlin.de>
Date: Sat, 24 Jun 2006 19:42:55 +0200
Message-Id: <1151170975.3181.73.camel@laptopd505.fenrus.org>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Ben Collins <bcollins@ubuntu.com>, linux-kernel@vger.kernel.org

On Sat, 2006-06-24 at 19:37 +0200, Stefan Richter wrote:
> 
> -               if (down_trylock(&video->sem)) {
> +               if (mutex_trylock(&video->mtx)) {

this is a bug!

mutex_trylock follows the spinlock trylock convention, not the semaphore
trylock convention!!!





