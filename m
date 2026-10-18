Date: Sun, 18 Oct 2026 22:15:20 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH 0/3] firewire: core: simplify pending transaction
 cancellation on card removal
Message-ID: <20261018131520.GA389835@sakamocchi.jp>
References: <20261018063056.329226-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
In-Reply-To: <20261018063056.329226-1-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

On Sun, Oct 18, 2026 at 03:30:53PM +0900, Takashi Sakamoto wrote:
> Hi,
> 
> This series simplifies the handling of pending transactions by using
> workqueue when a card is removed. It also improves the checking of
> preconditions for scheduling error callbacks by moving the warning check
> to the scheduling helper and using compiler-based context analysis to
> verify lock state.
> 
> 
> Takashi Sakamoto (3):
>   firewire: core: use workqueue to cancel all pending transactions on
>     card removal
>   firewire: core: check precondition when scheduling error callbacks
>   firewire: core: use context analysis to check lock state when
>     scheduling error callbacks
> 
>  drivers/firewire/core-card.c        |  4 +-
>  drivers/firewire/core-transaction.c | 76 ++++++++++++++---------------
>  2 files changed, 40 insertions(+), 40 deletions(-)

Applied to for-next branch.


Regards

Takashi Sakamoto



