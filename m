Message-ID: <4834A896.3040702@s5r6.in-berlin.de>
Date: Thu, 22 May 2008 00:56:22 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fix some broken hardware NMI interrupt
References: <411375292.14780@ustc.edu.cn> <48343F99.4030803@s5r6.in-berlin.de>
In-Reply-To: <48343F99.4030803@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: jszhang3@mail.ustc.edu.cn
Cc: krh@redhat.com, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Stefan Richter wrote:
> jszhang3@mail.ustc.edu.cn wrote:
>> Some broken pci-1394 card does not clear completely on-chip memory during boot, it
>> may cause pci parity error, then NMI interrupt.
> 
> Which card?
> 
> Is the problem still present in linux-2.6.26-rc3?
> 
> Or if you don't want to test 2.6.26-rc yet, please test 2.6.25.4 with
> the firewire patchkit from
> http://me.in-berlin.de/~s5r6/linux1394/updates/.  There were changes to
> fw-ohci which influence chip initialization.

PS:
And does the parity error happen with the ohci1394 driver too?
-- 
Stefan Richter
-=====-==--- -=-= =-==-
http://arcgraph.de/sr/



