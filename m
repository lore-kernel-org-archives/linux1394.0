Message-ID: <48343F99.4030803@s5r6.in-berlin.de>
Date: Wed, 21 May 2008 17:28:25 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fix some broken hardware NMI interrupt
References: <411375292.14780@ustc.edu.cn>
In-Reply-To: <411375292.14780@ustc.edu.cn>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: jszhang3@mail.ustc.edu.cn
Cc: krh@redhat.com, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

jszhang3@mail.ustc.edu.cn wrote:
> Some broken pci-1394 card does not clear completely on-chip memory during boot, it
> may cause pci parity error, then NMI interrupt.

Which card?

Is the problem still present in linux-2.6.26-rc3?

Or if you don't want to test 2.6.26-rc yet, please test 2.6.25.4 with
the firewire patchkit from
http://me.in-berlin.de/~s5r6/linux1394/updates/.  There were changes to
fw-ohci which influence chip initialization.
-- 
Stefan Richter
-=====-==--- -=-= =-=-=
http://arcgraph.de/sr/



