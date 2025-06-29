Date: Sun, 29 Jun 2025 11:48:36 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: Fwd: Adding timeouts to device access?
Message-ID: <20250629024836.GA16759@workstation.local>
References: <CACsxjPaHOUFB_p64ze49NazAmdiJg7frL2pAjQyUmvheZssJCA@mail.gmail.com>
 <CACsxjPZcUbe2ZwyWqLq_hVHzahJrn9v0fXSLKAccgwADH5v6SQ@mail.gmail.com>
 <CACsxjPbD4H=GUqkK8JhwithvZybrfokduEC+wnozn_awdHyOSg@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <CACsxjPbD4H=GUqkK8JhwithvZybrfokduEC+wnozn_awdHyOSg@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?utf-8?B?4oCN5bCP5aSq?= <nospam@kota.moe>
Cc: linux1394-devel@lists.sourceforge.net

Hi,

I'm sorry to be late for reply, however I was traveling.

On Mon, Jun 23, 2025 at 05:53:47PM +1000, ‍小太 wrote:
> Hello, I tried sending an email (see below) to
> linux1394-devel@lists.sourceforge.net a few days ago but it hasn't showed
> up on the archive:
> https://sourceforge.net/p/linux1394/mailman/linux1394-devel/?viewmonth=202506
> Is it awaiting moderation or got dropped as spam? Did I send it wrong?

The moderation of list is kind of outside what I usually deal with,
unforntunately. Additionally, the moderators of list is inactive so long.

> ---------- Forwarded message ---------
> From: ‍小太 <nospam@kota.moe>
> Date: Fri, 20 Jun 2025 at 19:23
> Subject: Re: Adding timeouts to device access?
> To: <linux1394-devel@lists.sourceforge.net>
> 
> 
> On Fri, 20 Jun 2025 at 19:17, ‍小太 <nospam@kota.moe> wrote:
> 
> > Hello, I've been trying to debug an odd issue with my hardware where it
> > sometimes just stops responding (hardware failure is my guess at the
> > moment).
> > This resulted in hung tasks in the kernel that sometimes even prevents the
> > OS from cleanly shutting down
> >
> > In particular, I believe these lines are prone to hanging indefinitely in
> > the event the hardware fails to respond:
> >  -
> > https://github.com/torvalds/linux/blob/75f5f23f8787c5e184fcb2fbcd02d8e9317dc5e7/drivers/firewire/core-card.c#L753
> >  -
> > https://github.com/torvalds/linux/blob/75f5f23f8787c5e184fcb2fbcd02d8e9317dc5e7/drivers/firewire/core-transaction.c#L433
> >
> > Would it make sense to turn these into wait_for_completion_timeout() or
> > even wait_for_completion_interruptible_timeout() instead?
> > If so, some questions:
> >  - What would be a reasonable timeout value? 1 second? Less?
> >  - If fw_run_transaction() times out, what should it
> > return? RCODE_CANCELLED?
> >
> 
> Whoops, I was meant to include the hung task logs but forgot. Here they are
>
> (Snip)

Would I ask you the situation facing the issue? Especially, what kind of
1394 OHCI hardware you used.


Thanks

Takashi Sakamoto



