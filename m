From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] fix printk parameter types
Message-ID: <20030828173857.GL8140@phunnypharm.org>
References: <20030827220016.08c6eed0.rddunlap@osdl.org>
Mime-Version: 1.0
In-Reply-To: <20030827220016.08c6eed0.rddunlap@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug 28 10:49:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Randy.Dunlap" <rddunlap@osdl.org>
Cc: linux1394-devel@lists.sourceforge.net, akpm@osdl.org

On Wed, Aug 27, 2003 at 10:00:16PM -0700, Randy.Dunlap wrote:
> 
> Please apply.
> 
> patch_name:	fw_printk_sizes.patch
> patch_version:	2003-08-27.18:16:22
> author:		Randy.Dunlap <rddunlap@osdl.org>
> description:	ieee1394: fix gcc warnings of incorrect printk
> 		parameter types;
> product:	Linux
> product_versions: 260-test4
> maintainer:	bcollins@debian.org
> diffstat:	=
>  drivers/ieee1394/ieee1394_transactions.c |    2 +-
>  drivers/ieee1394/raw1394.c               |    4 ++--
>  2 files changed, 3 insertions(+), 3 deletions(-)

Applied, thanks.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



