Message-ID: <4797C03D.80409@s5r6.in-berlin.de>
Date: Wed, 23 Jan 2008 23:31:25 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: replace rmb() with smp_rmb() in
	bus_reset_tasklet()
References: <4797AA5D.5000106@redhat.com>
In-Reply-To: <4797AA5D.5000106@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> Not sure if its actually necessary, but for consistency's sake with the
> forthcoming patches for the 'giving up on config rom' issue, I'm thinking we
> should replace the rmb() calls in fw-ohci.c's bus_reset_tasklet() with
> smp_rmb() calls.

rmb() -> smp_rmb() is not right this time.  At this place the barriers
ensure ordering in accesses to memory which is
  - written by the PCI device and
  - read by a CPU.

The fw_device.generation and fw_device.node_id however are
  - written by a CPU and
  - read by a CPU.

So, in the former case we have full "hardware parallelism".  In the
latter case, we have "hardware parallelism" on SMP systems (with
different consequences depending on CPU architecture) and concurrency
due to one context possibly preempting the other.

I don't claim I fully understand those matters (evidence: the rmb()
versus smp_rmb() issue with the other patches), so someone correct me if
I'm wrong, or if the special circumstances in the self ID buffer reading
code in bus_reset_tasklet make these explicit barriers unnecessary.  The
fw_error() call for example has implicit barrier characteristics.  But
these characteristics aren't too well defined; also, somebody might
rewrite the self ID check in the future and miss that the fw_error() was
a required barrier of some kind, hence I rather leave the explicit
barriers there.

One thing we could do though is to fold the second comment block into
the first comment block and redact it a bit.  The goal should be to make
it as obvious as possible why these barriers are there.

> Hopefully, this patch comes through in a quoteable format w/my gpg crap turned
> off... :)

Seamonkey and TkRat still don't include the patch in the quote.

PS:
Because I am not sure of myself in such matters, I usually cross-post
patches of this kind to LKML to get some more eyes on it early.
-- 
Stefan Richter
-=====-==--- ---= =-===
http://arcgraph.de/sr/



