Date: Tue, 3 Nov 2026 12:56:50 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH] firewire: ohci: avoid potential deadlock when queueing
 AT local requests
Message-ID: <20261103035650.GA1229640@sakamocchi.jp>
References: <20261102033058.1184485-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
In-Reply-To: <20261102033058.1184485-1-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

On Mon, Nov 02, 2026 at 12:30:58PM +0900, Takashi Sakamoto wrote:
> AT local requests are retrieved from the queue in process context
> (workqueue), while requests can be added to the queue from any context
> through __fw_send_request(). The queue is protected by a spinlock, but
> interrupts are still enabled when acquiring the lock in the former case.
> 
> This can lead to a deadlock if the same lock is acquired from interrupt
> context while it is already held.
> 
> Avoid the deadlock by using a pair of spin_lock_irqsave() and
> spin_unlock_irqrestore() to protect access to the queue.
> 
> Fixes: 5fe52c6aa28e ("firewire: ohci: use workqueue to handle error case of AT request/response packet queueing")
> Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
> ---
>  drivers/firewire/ohci.c | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)

Applied to for-linus branch.


Regards

Takashi Sakamoto



