Message-ID: <4327408F.7030602@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ieee1394/amdtp: undefined symbol schedule_timeout_interruptible
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 13 14:13:31 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: bcollins@debian.org, scjody@steamballoon.com

I wrote on 2004-09-10:
> The following patch is derived from linux-2.6.13.1 and is intended
> for svn.linux1394.org's trunk.
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> 
> Index: amdtp.c
> ===================================================================
> --- amdtp.c	(revision 1322)
> +++ amdtp.c	(working copy)
> @@ -320,7 +320,8 @@
>  			if ((control & OHCI1394_CONTEXT_ACTIVE) == 0)
>  				break;
>  
> -			schedule_timeout_interruptible(1);
> +			set_current_state(TASK_INTERRUPTIBLE);
> +			schedule_timeout(1);
>  		}
>  	}
>  }

Don't apply. schedule_timeout_interruptible() has become available in 
Linus' tree three days ago.
-- 
Stefan Richter
-=====-=-=-= =--= -==-=
http://arcgraph.de/sr/



