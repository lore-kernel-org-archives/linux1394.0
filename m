Date: Tue, 17 Jun 2014 12:25:11 -0700
From: Greg KH <greg@kroah.com>
Subject: Re: [PATCH 08/24] drivers/firmware: return actual error on sysfs init
Message-ID: <20140617192511.GE4628@kroah.com>
References: <53A050BA.9010004@oracle.com>
MIME-Version: 1.0
In-Reply-To: <53A050BA.9010004@oracle.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jeff Liu <jeff.liu@oracle.com>
Cc: linux1394-devel@lists.sourceforge.net, LKML <linux-kernel@vger.kernel.org>

On Tue, Jun 17, 2014 at 10:29:14PM +0800, Jeff Liu wrote:
> From: Jie Liu <jeff.liu@oracle.com>
> 
> This patch fix all sysfs init functions under firmware subsystems
> to return the actual error if call kset_create_and_add() failed.
> 
> Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>
> Signed-off-by: Jie Liu <jeff.liu@oracle.com>
> ---
>  drivers/firmware/dmi-sysfs.c       | 4 +++-
>  drivers/firmware/edd.c             | 4 ++--
>  drivers/firmware/efi/efivars.c     | 4 ++--
>  drivers/firmware/efi/runtime-map.c | 4 ++--
>  drivers/firmware/memmap.c          | 4 ++--
>  5 files changed, 11 insertions(+), 9 deletions(-)

Stefan, please do not take this patch.

thanks,

greg k-h



