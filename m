Message-ID: <443FA0AB.5030705@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC PATCH] sbp2: remove manipulation of inquiry response
References: <tkrat.d3b4470a9a767dd4@s5r6.in-berlin.de>
In-Reply-To: <tkrat.d3b4470a9a767dd4@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 14 06:18:03 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jody McIntyre <scjody@modernduck.com>

I wrote on 2006-04-08:
> This code became ineffective a few Linux releases ago and is
> apparently not required anyway.
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

This RFC PATCH is hereby declared to be a PATCH. :-)

> Index: linux-2.6.17-rc1/drivers/ieee1394/sbp2.c
> ===================================================================
> --- linux-2.6.17-rc1.orig/drivers/ieee1394/sbp2.c	2006-04-08 09:43:33.000000000 +0200
> +++ linux-2.6.17-rc1/drivers/ieee1394/sbp2.c	2006-04-08 20:40:00.000000000 +0200
> @@ -2079,33 +2079,6 @@ static unsigned int sbp2_status_to_sense
>  }
>  
>  /*
> - * This function is called after a command is completed, in order to do any necessary SBP-2
> - * response data translations for the SCSI stack
> - */
> -static void sbp2_check_sbp2_response(struct scsi_id_instance_data *scsi_id,
> -				     struct scsi_cmnd *SCpnt)
> -{
[...]

-- 
Stefan Richter
-=====-=-==- -=-- -===-
http://arcgraph.de/sr/



