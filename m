Message-ID: <43EE574D.50301@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] sbp2: update 36byte inquiry workaround (fix compatibility
 regression)
References: <tkrat.5fb1b168e0d808fe@s5r6.in-berlin.de>
In-Reply-To: <tkrat.5fb1b168e0d808fe@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 11 13:31:05 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andreas Plesch <plesch@fas.harvard.edu>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> Since about Linux 2.6.14, sbp2's inquiry workaround did not work anymore
> due to changes in the SCSI layer. Update it to become effective again.
> Testing one of the two known affected bridges has shown that skip_ms_page_8
> is required as well.

Andreas,

if you still have access to the QPS DVD writer and also to a Linux box
with kernel 2.6.14 or later, it would be nice if you could test the patch.
In order to apply it cleanly to 2.6.14.x or 2.6.15.x (instead of a
2.6.16-rc pre-release), an update of the whole IEEE 1394 subsystem might
be necessary: http://me.in-berlin.de/~s5r6/linux1394/updates/
-- 
Stefan Richter
-=====-=-==- --=- -=-==
http://arcgraph.de/sr/



