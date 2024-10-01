Date: Tue, 1 Oct 2024 19:05:18 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH v1] firewire: Correct some typos
Message-ID: <20241001100518.GA124709@workstation.local>
References: <20240930023344.7535-1-shenlichuan@vivo.com>
MIME-Version: 1.0
In-Reply-To: <20240930023344.7535-1-shenlichuan@vivo.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Shen Lichuan <shenlichuan@vivo.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, opensource.kernel@vivo.com

Hi,

On Mon, Sep 30, 2024 at 10:33:44AM +0800, Shen Lichuan wrote:
> Fixed some confusing typos that were currently identified with codespell,
> the details are as follows:
> 
> drivers/firewire/core-topology.c:59: containted ==> contained
> drivers/firewire/core.h:83: reenable ==> re-enable
> drivers/firewire/ohci.c:1387: apppends ==> appends
> drivers/firewire/ohci.c:2216: superceded ==> superseded
> drivers/firewire/ohci.c:2617: litte ==> little
> 
> Signed-off-by: Shen Lichuan <shenlichuan@vivo.com>
> ---
>  drivers/firewire/core-topology.c | 2 +-
>  drivers/firewire/core.h          | 2 +-
>  drivers/firewire/ohci.c          | 6 +++---
>  3 files changed, 5 insertions(+), 5 deletions(-)

Applied to for-next branch.


Thanks

Takashi Sakamoto



