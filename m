From: Ben Collins <bcollins@debian.org>
Subject: Re: [patch 1/4] ieee1394 - uninitialize static variables - ieee1394_core
Message-ID: <20050701164143.GA24414@phunnypharm.org>
References: <20050630215411.846530000@>
Mime-Version: 1.0
In-Reply-To: <20050630215411.846530000@>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul  1 11:02:33 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: domen@coderock.org
Cc: linux1394-devel@lists.sourceforge.net, Carlo Perassi <carlo@linux.it>

All applied for ieee1394. Will sync to Linus soon. Thanks.

On Thu, Jun 30, 2005 at 11:54:10PM +0200, domen@coderock.org wrote:
> From: Carlo Perassi <carlo@linux.it>
> 
> 
> One of the tasks at http://janitor.kernelnewbies.org/TODO
> is described as
> "
> uninitialize static variables initialized to 0, to make it go to the
> .bss, instead of .data.
> "
> 
> To proof that it is still guaranteed that those variables will be
> initialized to zero
> 
> Tom Bradley <tojabr@gmail.com> (on the kernel-janitors mailing list)
> wrote
> "
> the default for gcc is `-fzero-initialized-in-bss', the kernel
> makefile does not change this therefore bss is zeroed, this is
> documented in the gcc manpage.
> "
> 
> and David P Howell <david.p.howell@intel.com> added that
> "
> By definition .bss is always zero'ed by the implementation.
> "
> 
> This patch uninitializes a static int initialized to 0.
> 
> Signed-off-by: Carlo Perassi <carlo@linux.it>
> Signed-off-by: Domen Puncer <domen@coderock.org>
> ---
>  ieee1394_core.c |    2 +-
>  1 files changed, 1 insertion(+), 1 deletion(-)
> 
> Index: quilt/drivers/ieee1394/ieee1394_core.c
> ===================================================================
> --- quilt.orig/drivers/ieee1394/ieee1394_core.c
> +++ quilt/drivers/ieee1394/ieee1394_core.c
> @@ -52,7 +52,7 @@
>  /*
>   * Disable the nodemgr detection and config rom reading functionality.
>   */
> -static int disable_nodemgr = 0;
> +static int disable_nodemgr;
>  module_param(disable_nodemgr, int, 0444);
>  MODULE_PARM_DESC(disable_nodemgr, "Disable nodemgr functionality.");
>  
> 
> --
> 

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



