From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] sbp2 query logins support
Message-ID: <20030416023432.GJ16706@phunnypharm.org>
References: <20030415215343.GA28686@ca-server1.us.oracle.com> <20030415235811.GG16706@phunnypharm.org> <20030416010736.GA3678@ca-server1.us.oracle.com>
Mime-Version: 1.0
In-Reply-To: <20030416010736.GA3678@ca-server1.us.oracle.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 15 19:42:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manish Singh <manish.singh@oracle.com>
Cc: James Goodwin <jamesg@filanet.com>, linux1394-devel@lists.sourceforge.net

> @@ -1241,10 +1273,26 @@
>  		pci_free_consistent(hi->host->pdev,
>  				    sizeof(struct sbp2_logout_orb),
>  				    scsi_id->logout_orb,
> -				    scsi_id->reconnect_orb_dma);
> +				    scsi_id->logout_orb_dma);
>  		SBP2_DMA_FREE("single logout orb");
>  	}

Damn, that's one hell of a bug fix there.

Patch is being applied if for no other reason than this thinko fix :)

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



