From: Ben Collins <bcollins@debian.org>
Subject: Re: static 2.4.21-rc1-cset-1.1122-to-1.1137 oops
Message-ID: <20030426233736.GK2774@phunnypharm.org>
References: <20030426173207.GA5296@suse.de> <20030426185214.GA7649@suse.de>
Mime-Version: 1.0
In-Reply-To: <20030426185214.GA7649@suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 26 16:56:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: linux1394-devel@lists.sourceforge.net

> Well, it worked once with cset 1.1130, somehow.
> The bug is that highmem_io is defined, so we branch at the end of
> initialize_merge_fn(). PCI_DMA_BUS_IS_PHYS is 1, and finally
> SHpnt->pci_dev is NULL...
> 
> Is there a better solution than this one?
> 
> Index: sbp2.c
> ===================================================================
> --- sbp2.c      (revision 909)
> +++ sbp2.c      (working copy)
> @@ -3137,7 +3137,7 @@
>         .cmd_per_lun =                  SBP2_MAX_CMDS_PER_LUN,
>         .can_queue =                    SBP2_MAX_SCSI_QUEUE,
>         .emulated =                     1,
> -       .highmem_io =                   1,
> +       .highmem_io =                   0,
>  };
>  
>  static int sbp2_module_init(void)

Probably has to do with not setting pdev from out 1394 host. Thanks for
tracking this down, let me see if I can come up with a patch.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



