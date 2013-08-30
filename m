MIME-Version: 1.0
Date: Fri, 30 Aug 2013 08:45:49 +0200
From: Stephan Gatzka <stephan.gatzka@gmail.com>
Subject: Re: [PATCH 2/2] firewire: Fix deadlock at bus reset
In-Reply-To: <20130829224627.40dba90a@stein>
References: <1377543005-1255-1-git-send-email-stephan.gatzka@gmail.com>
	<1377543005-1255-2-git-send-email-stephan.gatzka@gmail.com>
	<20130829224627.40dba90a@stein>
Message-ID: <c318d6ff545e333b2440eb5a5d359627@gatzka.org>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net


> Thanks for this.  Committed to linux1394.git with the following 
> changes:
>   - Reverted order of destroy_workqueue and pci_unregister_driver.
>     The workqueue needs to remain available until the last fw_ohci
>     instance has been shut down.
>   - Dropped WQ_NON_REENTRANT from the workqueue allocation.  This flag
>     is only a dummy since kernel 3.7 and is planned to be removed from 
> the
>     workqueue API.
>   - Slightly edited changelog.

Wouldn't it make sense to also post it to stable@vger.kernel.org to 
merge it at least int 3.10.x ?





