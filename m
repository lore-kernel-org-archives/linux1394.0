Date: Sun, 18 Oct 2026 13:26:47 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH 0/2] firewire: core: remove unnecessary work cancellation
Message-ID: <20261018042647.GA299334@sakamocchi.jp>
References: <20261017153339.267337-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
In-Reply-To: <20261017153339.267337-1-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

On Sun, Oct 18, 2026 at 12:33:37AM +0900, Takashi Sakamoto wrote:
> Hi,
> 
> The error callback work is scheduled only after the transaction instance
> has been removed from the pending list, making it pointless to cancel
> the work by iterating over the list.
> 
> This series removes the unnecessary cancellation and uses the existing
> helper function to schedule error callbacks.
> 
> 
> Takashi Sakamoto (2):
>   firewire: core: don't disable error work for transaction
>   firewire: core: reuse helper function for scheduling error callbacks
> 
>  drivers/firewire/core-transaction.c | 30 +++++++++++++++++------------
>  1 file changed, 18 insertions(+), 12 deletions(-)

Applied to for-next branch.


Regards

Takashi Sakamoto



