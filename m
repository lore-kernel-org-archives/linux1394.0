From: Nishanth Aravamudan <nacc@us.ibm.com>
Subject: Re: [-mm PATCH 21/32] ieee1394: fix-up schedule_timeout() usage
Message-ID: <20051111231655.GC13904@us.ibm.com>
References: <20050815180514.GC2854@us.ibm.com> <20050815182254.GX2854@us.ibm.com> <4375240B.1040803@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <4375240B.1040803@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 11 15:17:10 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On 12.11.2005 [00:06:51 +0100], Stefan Richter wrote:
> [Cc list shortened]
> 
> Nishanth Aravamudan wrote on 2005-08-15:
> >Description: Use schedule_timeout_interruptible() instead of
> >set_current_state()/schedule_timeout() to reduce kernel size.
> >
> >Signed-off-by: Nishanth Aravamudan <nacc@us.ibm.com>
> >
> >---
> >
> > drivers/ieee1394/amdtp.c |    3 +--
> > 1 files changed, 1 insertion(+), 2 deletions(-)
> [...]
> 
> I just noticed that this patch was included in Linus' tree 4 days ago. 
> Remember that amdtp is about to vanish entirely. See 
> Documentation/feature-removal-schedule.txt. This is the reason why I did 
> not bring your patch along when I readied the last bits from 
> svn.linux1394.org for merge with -mm in September. Sorry, I should have 
> notified you back then.

Ah ok, sorry, I didn't check feature-removal. My fault. I guess it's a
small bit of churn, if you merge up soon, as the driver is supposed to
disappear this month?

Thanks,
Nish



