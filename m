Date: Mon, 28 Sep 2026 07:34:12 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH 0/4] firewire: cdev: code refactoring
Message-ID: <20260927223412.GA90046@sakamocchi.jp>
References: <20260927034343.28076-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
In-Reply-To: <20260927034343.28076-1-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

On Sun, Sep 27, 2026 at 12:43:39PM +0900, Takashi Sakamoto wrote:
> Hi,
> 
> The cdev implementation includes some useless locking, goto, and waking
> up. This series arranges the implementation to remove them.
> 
> Takashi Sakamoto (4):
>   firewire: cdev: remove unnecessary client locking for fw_device
>     members
>   firewire: cdev: wake up client from queue_event() only when any event
>     is available
>   firewire: cdev: use xchg() to exchange pointer value
>   firewire: cdev: refactor event copying to remove goto statement
> 
>  drivers/firewire/core-cdev.c | 61 +++++++++++++++---------------------
>  1 file changed, 26 insertions(+), 35 deletions(-)

Applied to for-next branch.


Regards

Takashi Sakamoto



