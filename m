Date: Tue, 29 Sep 2026 07:57:01 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH 0/2] firewire: cdev: replace spin lock with mutex
Message-ID: <20260928225701.GA25983@sakamocchi.jp>
References: <20260927230724.119305-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
In-Reply-To: <20260927230724.119305-1-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

On Mon, Sep 28, 2026 at 08:07:22AM +0900, Takashi Sakamoto wrote:
> Hi,
> 
> All execution paths in the cdev layer now run in process context.
> 
> This series replaces the spin lock with mutex to avoid CPU consumption
> while waiting for the lock.
> 
> 
> Takashi Sakamoto (2):
>   firewire: cdev: use atomic_t for iso_resource_auto todo member
>   firewire: cdev: use mutex for client locking
> 
>  drivers/firewire/core-cdev.c | 89 ++++++++++++++++++------------------
>  1 file changed, 45 insertions(+), 44 deletions(-)

Applied to for-next branch.


Regards

Takashi Sakamoto



