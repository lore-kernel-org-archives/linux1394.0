From: Ben Collins <bcollins@debian.org>
Subject: Re: Patch for setting root reliably
Message-ID: <20021021183803.GJ536@phunnypharm.org>
References: <20021021173157.GE536@phunnypharm.org> <000101c2792a$3a0022f0$2b416b82@ai.sri.com>
Mime-Version: 1.0
In-Reply-To: <000101c2792a$3a0022f0$2b416b82@ai.sri.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 11:39:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kurt Konolige <konolige@AI.SRI.COM>
Cc: linux1394-devel@lists.sourceforge.net

>  
> Index: ./ohci1394.c
> ===================================================================
> --- ./ohci1394.c
> +++ ./.svn/tmp/ohci1394.c.62684.00001.tmp	Wed Sep 11 13:19:45 2002
> @@ -38,6 +38,7 @@

> @@ -1239,6 +1245,9 @@
>  		DBGMSG(ohci->id, "PhyReqFilter=%08x%08x\n",
>  		       reg_read(ohci,OHCI1394_PhyReqFilterHiSet),
>  		       reg_read(ohci,OHCI1394_PhyReqFilterLoSet));
> +
> +		/* see if we have set up cycle master correctly */
> +		hpsb_check_cycle_master(ohci->host);
>  	}
>  
>  	/* Make sure we handle everything, just in case we accidentally

Shouldn't this be something that occurs in the subsystem, not in
ohci1394?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



