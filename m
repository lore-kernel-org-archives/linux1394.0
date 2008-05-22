Message-ID: <48357756.3060602@s5r6.in-berlin.de>
Date: Thu, 22 May 2008 15:38:30 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fix some broken hardware NMI interrupt
References: <411458028.04591@ustc.edu.cn>
In-Reply-To: <411458028.04591@ustc.edu.cn>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: JiSheng Zhang <jszhang3@mail.ustc.edu.cn>
Cc: krh@redhat.com, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

JiSheng Zhang wrote:
>> From: Stefan Richter <stefanr@s5r6.in-berlin.de>
>> jszhang3@mail.ustc.edu.cn wrote:
>>> Some broken pci-1394 card does not clear completely on-chip memory during
>>> boot, it
>>> may cause pci parity error, then NMI interrupt.
>> 
>> Which card?
> hmm, one card using VIA chip.
>> 
>> Is the problem still present in linux-2.6.26-rc3?
> It seems that the problem disappeared. Thanks

Great, thanks for testing.

I hope this is now permanently fixed.  Should it ever appear again, just
tell us.
-- 
Stefan Richter
-=====-==--- -=-= =-==-
http://arcgraph.de/sr/



