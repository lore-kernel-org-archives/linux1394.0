MIME-Version: 1.0
Date: Wed, 22 May 2013 10:47:46 +0200
From: Stephan Gatzka <stephan.gatzka@gmail.com>
Subject: Re: function call =?UTF-8?Q?fw=5Fiso=5Fresource=5Fmange=28=2E=2E?=
	=?UTF-8?Q?=29=20=28core-iso=2Ec=29=20does=20not=20return?=
In-Reply-To: <519BA6AC.1080600@hurleysoftware.com>
References: <8ac7ca3200325ddf85ba57aa6d000f70@gatzka.org>
	<519BA6AC.1080600@hurleysoftware.com>
Message-ID: <18f8ffc14995a50a854d0d91a93dd9c8@gatzka.org>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: Heo <tj@kernel.org>, Tejun, linux1394-devel@lists.sourceforge.net, stefanr@s5r6.in-berlin.de


>> The deadlock occurs mainly because the firewire workqueue is allocated 
>> with WQ_MEM_RECLAIM. That's why a so called rescuer thread is started 
>> while allocating the wq.
>                       ^^^^^^
> Are there other conditions which contribute?  For example, Ralf 
> reported that
> having the bus_reset_work on its own wq delayed but did not eliminate 
> the
> deadlock.

No, I said "mainly" because the trigger is not really WQ_MEM_RECLAIM. 
WQ_MEM_RECLAIM only leads to the situation where a deadlock might occur 
because of no work progress.

> 
> FWIW, I still believe that we should revert to the original bus reset
> as tasklet and redo the TI workaround to use TI-workaround-specific 
> versions
> of non-sleeping PHY accesses.

Hm. No, if you ask me, I'm have the same opinion like Stefan. In 
general, I like it more to work in process/thread context to be more 
preemptible and have a richer set of synchronization mechanisms.

Regards,

Stephan



