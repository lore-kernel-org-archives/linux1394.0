Message-ID: <46CFE778.8070307@s5r6.in-berlin.de>
Date: Sat, 25 Aug 2007 10:25:28 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Add ref-counting for sbp2 orbs.
References: <1187996398981-git-send-email-krh@redhat.com>
In-Reply-To: <1187996398981-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian Høgsberg wrote:
> This handles the case where we get the status write before getting the
> complete_transaction callback ("status write for unknown orb").

Aha, so that was the cause.

I could reproduce the issue on i386 SMP which does IRQ balancing, but
not on x86-64 SMP which serves all IRQs on the same CPU core.  When the
card's IRQ handler is handed over to the other core, the bottom halves
which complete ORB_POINTER write and handle status write may be called
out of order.  I don't think SBP-2 targets will delay the ORB_POINTER
transaction response until after performing the SCSI command and
returning command status.

(I didn't run the same test regime on x86-64 like on i386 though,
because of disk space constraints.)

I'm testing i386 with your patch right now.  So far so good.  Looks like
I will append "fix command abortion" to your patch title when committing.
-- 
Stefan Richter
-=====-=-=== =--- ==--=
http://arcgraph.de/sr/



