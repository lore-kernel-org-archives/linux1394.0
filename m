Date: Mon, 21 Sep 2026 12:02:08 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH] firewire: core: consolidate lock scopes for event
 waiting in dequeue function
Message-ID: <20260921030208.GB283306@sakamocchi.jp>
References: <20260920104745.212753-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
In-Reply-To: <20260920104745.212753-1-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

On Sun, Sep 20, 2026 at 07:47:45PM +0900, Takashi Sakamoto wrote:
> Current implementation uses the spinlock in the card structure to
> serialize accesses to the event list. The dequeue_event() function yields
> the CPU while waiting for the condition to become true, but checks the
> list without acquiring the spinlock. It acquires the spinlock when
> operating the list, however it assumes that the list has at least one
> entry.
> 
> This can cause problems when multiple threads execute read(2) system calls
> concurrently, since the list can become empty after rescheduling but before
> the list operation, depending on the scheduling order of the two threads.
> 
> Use a wait_event variant that reacquires the lock after being
> rescheduled, before checking the condition.
> 
> Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
> ---
>  drivers/firewire/core-cdev.c | 26 +++++++++++++++++---------
>  1 file changed, 17 insertions(+), 9 deletions(-)

Applied to for-next branch.


Regards

Takashi Sakamoto



