Message-ID: <5319B4B2.8070500@hurleysoftware.com>
Date: Fri, 07 Mar 2014 06:59:46 -0500
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: [PATCH 0/3] bm_work LOCK_COMPARE_SWAP fixes
References: <1392729586-5021-1-git-send-email-peter@hurleysoftware.com>
In-Reply-To: <1392729586-5021-1-git-send-email-peter@hurleysoftware.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

ping?

On 02/18/2014 08:19 AM, Peter Hurley wrote:
> Stefan,
>
> This series fixes a problem with BUS_MANAGER_ID transaction failures
> in bm_work causing needless bus resets.
>
> The situation arises most often when my TI TSB43AB22(A) is already
> the root + IRM and I attach a new node. After the first bus reset,
> if the TI remains root, then its bm_work calculates the new gap
> count and initiates a new bus reset. Meanwhile, the new node's
> bm_work starts and tries to perform a BUS_MANAGER_ID LOCK_COMPARE_SWAP
> to the TI, which fails, prompting yet another bus reset. Sometimes
> this cycle can go on for 5 or more bus reset + bm_work failures.
>
> This series fixes this problem by deferring bm_work if the CAS
> transaction fails. Only 3 unsuccessful deferrals are allowed before
> bm_work will force a new bus reset.
>
> This series also fixes a problem where a deferred bm_work prevents
> an immediate bm_work from running.
>
> Regards,
>
> Peter Hurley (3):
>    firewire: core: Refactor BUS_MANAGER_ID txn result handling
>    firewire: core: Fix BUS_MANAGER_ID txn failure
>    firewire: core: Start delayed bm_work immediately if rescheduled
>
>   drivers/firewire/core-card.c     | 82 ++++++++++++++++++++++++----------------
>   drivers/firewire/core-topology.c |  1 +
>   include/linux/firewire.h         |  1 +
>   3 files changed, 52 insertions(+), 32 deletions(-)
>




