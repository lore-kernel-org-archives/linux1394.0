From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] enable ohci1394_pci_suspend/resume on all PPC macs (patch taken from 2.6.13-rc2)
Message-ID: <20050709175323.GD29099@phunnypharm.org>
References: <200507091144.j69Bisrv032299@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200507091144.j69Bisrv032299@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  9 10:54:04 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Applied.

On Sat, Jul 09, 2005 at 01:44:54PM +0200, Stefan Richter wrote:
> Warning: I am not able to prove correctness of the patch.
> 
> - - - - - - - - - - - - 8< - - - - - - - - - - - -
> 
> Replace CONFIG_PMAC_PBOOK by CONFIG_PPC_PMAC/ in ohci1394's suspend
> and resume callbacks. Patch taken from linux-2.6.13-rc2. Original
> author of the patch is not known to me.
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> 
> 
> Index: trunk/ohci1394.c
> ===================================================================
> --- trunk/ohci1394.c	(revision 1297)
> +++ trunk/ohci1394.c	(working copy)
> @@ -3540,8 +3540,8 @@
>  
>  static int ohci1394_pci_resume (struct pci_dev *pdev)
>  {
> -#ifdef CONFIG_PMAC_PBOOK
> -	{
> +#ifdef CONFIG_PPC_PMAC
> +	if (_machine == _MACH_Pmac) {
>  		struct device_node *of_node;
>  
>  		/* Re-enable 1394 */
> @@ -3549,7 +3549,7 @@
>  		if (of_node)
>  			pmac_call_feature (PMAC_FTR_1394_ENABLE, of_node, 0, 1);
>  	}
> -#endif
> +#endif /* CONFIG_PPC_PMAC */
>  
>  	pci_enable_device(pdev);
>  
> @@ -3559,8 +3559,8 @@
>  
>  static int ohci1394_pci_suspend (struct pci_dev *pdev, pm_message_t state)
>  {
> -#ifdef CONFIG_PMAC_PBOOK
> -	{
> +#ifdef CONFIG_PPC_PMAC
> +	if (_machine == _MACH_Pmac) {
>  		struct device_node *of_node;
>  
>  		/* Disable 1394 */
> 
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by the 'Do More With Dual!' webinar happening
> July 14 at 8am PDT/11am EDT. We invite you to explore the latest in dual
> core and dual graphics technology at this free one hour event hosted by HP,
> AMD, and NVIDIA.  To register visit http://www.hp.com/go/dualwebinar
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



