Message-ID: <44E0C0FF.3040606@s5r6.in-berlin.de>
Date: Mon, 14 Aug 2006 20:29:19 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFT PATCH 2.6.17.x] ieee1394: sbp2: handle
	"sbp2util_node_write_no_wait failed"
References: <tkrat.acb16bacf038a751@s5r6.in-berlin.de>
In-Reply-To: <tkrat.acb16bacf038a751@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Oleg Verych <olecom@gmail.com>, Toerless Eckert <eckert@i4.informatik.uni-erlangen.de>, piergiorgio.sartor@nexgo.de

I wrote on 2006-08-12:
> This patch aims to fix http://bugzilla.kernel.org/show_bug.cgi?id=6948 .

The fix has been confirmed by the bug submitter.

...
> As a first test version, this patch contains some debug code and was
> created for application to 2.6.17.x.
...

I just posted an updated version of the patch to the list. The update
  - brings the patch current with the latest -mm patchset,
  - corrects the handling of rare corner cases, particularly mix-up with
    bus resets.
Due to time constraints I won't "backport" the latter corrections to the 
2.6.17.x variant of the patch. Those who want to use the new patch on 
top of Linux 2.6.17 or another stable release could take combo patches 
from http://me.in-berlin.de/~s5r6/linux1394/updates/.

Thanks to Piergiorgio for the very helpful feedback.
-- 
Stefan Richter
-=====-=-==- =--- -===-
http://arcgraph.de/sr/



