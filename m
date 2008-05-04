Message-ID: <481DCE16.3080007@s5r6.in-berlin.de>
Date: Sun, 04 May 2008 16:54:14 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: On patch "Let scsi_cmnd->cmnd use request->cmd buffer"
References: <tkrat.5db1d90bfe8d480e@s5r6.in-berlin.de>
	<481DA8EF.3010405@panasas.com>
	<tkrat.46744b15c43493a1@s5r6.in-berlin.de>
	<tkrat.4814bd8a1738df8c@s5r6.in-berlin.de>
	<481DBBE7.3060602@panasas.com>
In-Reply-To: <481DBBE7.3060602@panasas.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Boaz Harrosh <bharrosh@panasas.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-scsi@vger.kernel.org

Boaz Harrosh wrote:
> Stefan Richter wrote:
>>> --- linux.orig/drivers/ieee1394/sbp2.c
>>> +++ linux/drivers/ieee1394/sbp2.c
>> ...
>>>      memset(orb->cdb, 0, 12);
> 
> if you are at it?
> -     memset(orb->cdb, 0, 12);
> +     memset(orb->cdb, 0, sizeof(orb->cdb));

Right, I'll do that.
-- 
Stefan Richter
-=====-==--- -=-= --=--
http://arcgraph.de/sr/



