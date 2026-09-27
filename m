Date: Mon, 28 Sep 2026 07:34:35 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH 0/2] firewire: core/ohci: misc fixes for transaction
 cancellation
Message-ID: <20260927223435.GB90046@sakamocchi.jp>
References: <20260927044407.65497-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
In-Reply-To: <20260927044407.65497-1-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

On Sun, Sep 27, 2026 at 01:44:05PM +0900, Takashi Sakamoto wrote:
> Hi,
> 
> This series includes the misc fixes for the transaction cancellation.
> 
> Takashi Sakamoto (2):
>   firewire: ohci: remove unnecessary branch for timestamping when
>     cancelling transaction request packets
>   firewire: ohci: run work immediately when re-enabled in packet
>     cancellation
> 
>  drivers/firewire/core-transaction.c | 17 ++++++-----------
>  drivers/firewire/ohci.c             |  2 +-
>  2 files changed, 7 insertions(+), 12 deletions(-)

Applied to for-next branch.


Regards

Takashi Sakamoto



