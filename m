Date: Sun, 18 Aug 2024 10:48:37 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH] firewire: ohci: fix error path to detect initiated reset
 in TI TSB41BA3D phy
Message-ID: <20240818014837.GA188655@workstation.local>
References: <20240817091128.180303-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
In-Reply-To: <20240817091128.180303-1-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org, Dan Carpenter <dan.carpenter@linaro.org>

On Sat, Aug 17, 2024 at 06:11:28PM +0900, Takashi Sakamoto wrote:
> A commit 404957c1e207 ("firewire: ohci: use guard macro to serialize
> accesses to phy registers") refactored initiated_reset() helper function,
> while the error path was changed wrongly.
> 
> This commit fixes the bug.
> 
> Reported-by: Dan Carpenter <dan.carpenter@linaro.org>
> Fixes: 404957c1e207 ("firewire: ohci: use guard macro to serialize accesses to phy registers")
> Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
> ---
>  drivers/firewire/ohci.c | 15 ++++++++++-----
>  1 file changed, 10 insertions(+), 5 deletions(-)

Applied to for-next branch.


Regards

Takashi Sakamoto



