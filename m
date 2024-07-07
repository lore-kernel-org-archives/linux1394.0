Date: Mon, 8 Jul 2024 06:43:26 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH] Revert "firewire: ohci: use common macro to interpret
 be32 data in le32 buffer"
Message-ID: <20240707214326.GA16237@workstation.local>
References: <20240707134523.11784-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
In-Reply-To: <20240707134523.11784-1-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org, kernel test robot <lkp@intel.com>

On Sun, Jul 07, 2024 at 10:45:23PM +0900, Takashi Sakamoto wrote:
> This reverts commit f26a38e61c03fdfacb6b596e1daf665cf4526a60, since it
> causes the following sparse warnings:
> 
> sparse warnings: (new ones prefixed by >>)
> >> drivers/firewire/ohci.c:891:23: sparse: sparse: cast to restricted __be32
> >> drivers/firewire/ohci.c:891:23: sparse: sparse: cast from restricted __le32
>    drivers/firewire/ohci.c:892:23: sparse: sparse: cast to restricted __be32
>    drivers/firewire/ohci.c:892:23: sparse: sparse: cast from restricted __le32
>    drivers/firewire/ohci.c:893:23: sparse: sparse: cast to restricted __be32
>    drivers/firewire/ohci.c:893:23: sparse: sparse: cast from restricted __le32
>    drivers/firewire/ohci.c:905:31: sparse: sparse: cast to restricted __be32
>    drivers/firewire/ohci.c:905:31: sparse: sparse: cast from restricted __le32
>    drivers/firewire/ohci.c:914:31: sparse: sparse: cast to restricted __be32
>    drivers/firewire/ohci.c:914:31: sparse: sparse: cast from restricted __le32
>    drivers/firewire/ohci.c:939:18: sparse: sparse: cast to restricted __be32
>    drivers/firewire/ohci.c:939:18: sparse: sparse: cast from restricted __le32
>    drivers/firewire/ohci.c:2033:23: sparse: sparse: cast to restricted __be32
>    drivers/firewire/ohci.c:2033:23: sparse: sparse: cast from restricted __le32
>    drivers/firewire/ohci.c:2037:27: sparse: sparse: cast to restricted __be32
>    drivers/firewire/ohci.c:2037:27: sparse: sparse: cast from restricted __le32
>    drivers/firewire/ohci.c:2038:27: sparse: sparse: cast to restricted __be32
>    drivers/firewire/ohci.c:2038:27: sparse: sparse: cast from restricted __le32
> 
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/202407050656.03bw1YXA-lkp@intel.com/
> Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
> ---
>  drivers/firewire/ohci.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Applied to for-next branch.


Regards

Takashi Sakamoto



