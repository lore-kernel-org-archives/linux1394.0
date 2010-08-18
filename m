MIME-Version: 1.0
In-Reply-To: <4C6B9547.8060509@s5r6.in-berlin.de>
References: <tkrat.1e48e021935dc8b7@s5r6.in-berlin.de>
	<20100817143509.GC2838@zhy> <4C6AB76C.9060809@s5r6.in-berlin.de>
	<4C6B8562.1070902@ladisch.de> <4C6B9547.8060509@s5r6.in-berlin.de>
Date: Wed, 18 Aug 2010 17:08:37 +0800
Message-ID: <AANLkTimqt22PHNsYt=M4de9VwGEB7REKqtc4zOanZ+JB@mail.gmail.com>
Subject: Re: lockdep false positive? -- firewire-core transaction timer vs.
	scsi-core host lock
From: Yong Zhang <yong.zhang0@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Peter Zijlstra <peterz@infradead.org>, linux-kernel@vger.kernel.org, Johannes Berg <johannes@sipsolutions.net>, linux1394-devel@lists.sourceforge.net, Thomas Gleixner <tglx@linutronix.de>

On Wed, Aug 18, 2010 at 4:09 PM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> Again, is the term "interrupt contexts" meant to include softIRQ contexts?

I can't think out a scene which prevent del_timer_sync() from using in
softirq. :(

Then I go back and find that comments comes before linux-2.6.12,
then in linux-2.6.12, del_timer_sync() is like this:

int del_timer_sync(struct timer_list *timer)
{
	tvec_base_t *base;
	int i, ret =3D 0;

	check_timer(timer);

del_again:
	ret +=3D del_timer(timer);

	for_each_online_cpu(i) {
		base =3D &per_cpu(tvec_bases, i);
		if (base->running_timer =3D=3D timer) {
			while (base->running_timer =3D=3D timer) {
				cpu_relax();
				preempt_check_resched();
			}
			break;
		}
	}
	smp_rmb();
	if (timer_pending(timer))
		goto del_again;

	return ret;
}
EXPORT_SYMBOL(del_timer_sync);

Seems preempt_check_resched() is the proof of that comments, but
now del_timer_sync() is changed.

I don't know if there is any other restriction.

Thanks,
Yong

>
> (Nothing in firewire-core/-sbp2/-net etc. is called in hardware
> interrupts. =C2=A0BTW, we actually could and maybe should change all the
> spinlocks in them from spin_lock_irq to spin_lock_bh. =C2=A0Only
> firewire-ohci's local ohci->lock needs to be IRQ safe. =C2=A0OTOH this co=
uld
> change if somebody comes up with a migration of the stack to threaded
> IRQ handling.)
> --
> Stefan Richter
> -=3D=3D=3D=3D=3D-=3D=3D-=3D- =3D--- =3D--=3D-
> http://arcgraph.de/sr/
>



