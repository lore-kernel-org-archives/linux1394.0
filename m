Sender: Tejun Heo <htejun@gmail.com>
Date: Wed, 22 May 2013 18:39:33 +0900
From: Tejun Heo <tj@kernel.org>
Subject: Re: function call fw_iso_resource_mange(..) (core-iso.c) does not
	return
Message-ID: <20130522093933.GD3466@mtj.dyndns.org>
References: <8ac7ca3200325ddf85ba57aa6d000f70@gatzka.org>
	<20130521222817.3626b59d@stein> <519C8EEA.4090307@mail.de>
MIME-Version: 1.0
In-Reply-To: <519C8EEA.4090307@mail.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ralf Moder <ralf.moder@mail.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Hello,

On Wed, May 22, 2013 at 11:24:58AM +0200, Ralf Moder wrote:
> >But Ralf wrote on March 12:  "Other tests have shown that even the own
> >workqueue is not enough.  The deadlock also occurs here.  Not nearly as
> >often, but it happens.  Only  with the tasklet can I yet be sure that the
> >deadlock does not occur."  So, having a private workqueue just for this
> >single BH worklet alone is still not the answer.
> 
> Newer tests have shown that an own workqueue is sufficient to avoid
> the deadlock.With great probability, i made ​​a mistake in my previous
> tests. Maybe I forgot to save the changed file or to copy the newly
> compiled binary on the target.Definitely I can not reproduce the
> deadlock with an own work queue on our system (kernel 2.4.28 patched
> with Xenomai 2.6.1) now.

Chiming in without knowing the context but if you guys are having
problems with reproducibility of deadlocks due to concurrency
depletion, an easy way to test is setting @max_active to 1.  All
WQ_MEM_RECLAIM workqueues should always be able to make forward
progress with max concurrency level of 1.

Thanks.

-- 
tejun



