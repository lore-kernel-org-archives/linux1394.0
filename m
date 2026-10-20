Date: Tue, 20 Oct 2026 10:47:06 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH 0/2] firewire: core: misc fixes
Message-ID: <20261020014706.GA339928@sakamocchi.jp>
References: <20261019122555.328060-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
In-Reply-To: <20261019122555.328060-1-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

On Mon, Oct 19, 2026 at 09:25:53PM +0900, Takashi Sakamoto wrote:
> Hi,
> 
> This series fixes a few bugs introduced by recent changes.
> 
> Takashi Sakamoto (2):
>   firewire: core: adjust context_unsafe() usage for lockdep checks
>   firewire: core: replace drain_workqueue() with flush_workqueue()
> 
>  drivers/firewire/core-card.c        | 4 ++--
>  drivers/firewire/core-transaction.c | 3 ++-
>  2 files changed, 4 insertions(+), 3 deletions(-)

Applied to for-next branch.


Regards

Takashi Sakamoto



