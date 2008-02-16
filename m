Message-ID: <47B6FADB.1090203@s5r6.in-berlin.de>
Date: Sat, 16 Feb 2008 16:01:47 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 11/9 update] firewire: fw-sbp2: enforce a retry of
	__scsi_add_device if bus generation changed
References: <tkrat.f34e34fd91a0695f@s5r6.in-berlin.de>
	<47ACB449.3060200@s5r6.in-berlin.de>
	<tkrat.e02d667ba3320993@s5r6.in-berlin.de>
	<200802101336.57689.jwilson@redhat.com>
In-Reply-To: <200802101336.57689.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, linux-scsi@vger.kernel.org

Jarod Wilson wrote on 2008-02-10:
> Now *this* does the trick. I get the 'READ CAPACITY failed' as before, 
> then 'firewire_sbp2: fw1.0: error status: 0:4', followed by a new login and 
> SCSI probe, both of which are successful this time, disk is available for use 
> and all that good stuff.

FYI, I now committed this patch to linux1394-2.6.git after folding patch
 "firewire: fw-sbp2: retry login if scsi_device was offlined early" into it.
-- 
Stefan Richter
-=====-==--- --=- =----
http://arcgraph.de/sr/



