Date: Sat, 13 Jul 2024 09:38:38 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH v2] firewire: core: move copy_port_status() helper
 function to TP_fast_assign() block
Message-ID: <20240713003838.GA107956@workstation.local>
References: <20240712003010.87341-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
In-Reply-To: <20240712003010.87341-1-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

On Fri, Jul 12, 2024 at 09:30:10AM +0900, Takashi Sakamoto wrote:
> It would be possible to put any statement in TP_fast_assign().
> 
> This commit obsoletes the helper function and put its statements to
> TP_fast_assign() for the code simplicity.
> 
> Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
> ---
>  drivers/firewire/core-trace.c   | 11 -----------
>  include/trace/events/firewire.h | 15 ++++++++++-----
>  2 files changed, 10 insertions(+), 16 deletions(-)

Applied to for-next branch.


Regards

Takashi Sakamoto



