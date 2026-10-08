Date: Fri, 9 Oct 2026 06:53:33 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH v2 0/5] firewire: core/ohci: defer cancellation callbacks
 to workqueue
Message-ID: <20261008215333.GA216733@sakamocchi.jp>
References: <20261007093235.175742-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
In-Reply-To: <20261007093235.175742-1-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

On Wed, Oct 07, 2026 at 06:32:30PM +0900, Takashi Sakamoto wrote:
> Hi,
> 
> This series is take 2 of the previous one[1].
> 
> The current implementation invokes both packet and transaction callbacks
> from a workqueue when they complete normally[2][3]. In contrast, the
> cancellation paths invoke the callbacks synchronously while cancelling
> them.
> 
> Although the cancellation paths are guaranteed to run in process context,
> invoking the callbacks synchronously is undesirable because it makes
> callback execution depends on the context in which cancellation is
> executed.
> 
> This series defers the callbacks to a workqueue when cancelling the
> packets and transactions, so that callbacks are invoked from a workqueue
> in both normal completion and cancellation paths.
> 
> This also allows local AT packets to be cancelled. Local packets currently
> use a separate path and cannot be cancelled once queued. Make them use
> the same cancellation mechanism as remote packets.
> 
> Changes from v1:
> * Use prefixed local variable in the issued macro
> 
> [1] [PATCH 0/5] firewire: core/ohci: defer cancellation callbacks to workqueue
> https://lore.kernel.org/lkml/20261005112544.240552-1-o-takashi@sakamocchi.jp/
> [2] [PATCH 0/5] firewire: ohci: invoke all AT packet callbacks from a workqueue
> https://lore.kernel.org/lkml/20260919115017.859169-1-o-takashi@sakamocchi.jp/
> [3] [PATCH 0/3] firewire: core: invoke transaction callbacks in process context
> https://lore.kernel.org/lkml/20260921031931.287429-1-o-takashi@sakamocchi.jp/
> 
> Takashi Sakamoto (5):
>   firewire: core: expand close_transaction() into its callers and remove
>     it
>   firewire: ohci: schedule callback on workqueue when cancelling AT
>     request packet
>   firewire: ohci: allow AT local packet cancellation
>   firewire: core: schedule callback when cancelling pending transactions
>   firewire: core: fulfill kerneldoc for fw_cancel_transaction()
> 
>  drivers/firewire/core-transaction.c | 101 ++++++++++++++--------------
>  drivers/firewire/ohci.c             |  57 ++++++++++++----
>  2 files changed, 93 insertions(+), 65 deletions(-)

Applied fo for-next branch.


Regards

Takashi Sakamoto



