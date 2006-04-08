Message-ID: <4438070E.9000804@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC PATCH] sbp2: remove manipulation of inquiry response
References: <tkrat.d3b4470a9a767dd4@s5r6.in-berlin.de>
In-Reply-To: <tkrat.d3b4470a9a767dd4@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr  8 11:57:01 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux-scsi@vger.kernel.org
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> This code became ineffective a few Linux releases ago and is
> apparently not required anyway.

PS: Of my SBP-2 devices, 3 of 3 CD-RWs and 3 of 7 HDDs report a SCSI 
level of 0. With and without the patch.
-- 
Stefan Richter
-=====-=-==- -=-- -=---
http://arcgraph.de/sr/



