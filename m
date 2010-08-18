Subject: Re: lockdep false positive? -- firewire-core transaction timer vs.
	scsi-core host lock
From: Peter Zijlstra <peterz@infradead.org>
In-Reply-To: <4C6B8562.1070902@ladisch.de>
References: <tkrat.1e48e021935dc8b7@s5r6.in-berlin.de>
	<20100817143509.GC2838@zhy> <4C6AB76C.9060809@s5r6.in-berlin.de>
	<4C6B8562.1070902@ladisch.de>
Date: Wed, 18 Aug 2010 10:59:02 +0200
Message-ID: <1282121942.1926.3552.camel@laptop>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux-kernel@vger.kernel.org, Yong Zhang <yong.zhang0@gmail.com>, Stefan Richter <stefanr@s5r6.in-berlin.de>, Johannes Berg <johannes@sipsolutions.net>, linux1394-devel@lists.sourceforge.net, Thomas Gleixner <tglx@linutronix.de>

On Wed, 2010-08-18 at 09:01 +0200, Clemens Ladisch wrote:
> +retry:
>         spin_lock_irqsave(&card->lock, flags);
>         list_for_each_entry(t, &card->transaction_list, link) {
>                 if (t =3D=3D transaction) {
> +                       if (!del_timer(&t->split_timeout_timer)) {
> +                               /* wait for the timer to cancel it */
> +                               spin_unlock_irqrestore(&card->lock, flags=
);
> +                               cpu_relax();
> +                               goto retry;
> +                       }=20

Open-coding spin loops like that is really ugly, and could cause trouble
for -rt.

Also, I believe that if you want the very same semantics as before, you
need to use try_to_del_timer_sync(), not del_timer().

Also, if del_timer_sync() is not allowed from any interrupt context
(including softirq) then doing the spin-loop like that doesn't actually
solve anything.

Thomas, any comments?



