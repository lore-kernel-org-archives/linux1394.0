Message-ID: <3DF34A9F.1090406@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: [Linux1394-cvslog] rev 695 - trunk
References: <200212060024.gB60O4YW016042@hirsch.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Dec  8 05:37:02 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
>>Modified:
>>   trunk/raw1394.c
>>Log:
>>Patch from Manfred Weihs to fix deallocation of an unallocated tlabel.
> 
> 
> Is branches/linux-2.4/raw1394.c (rev 601) affected?

Yes. The linux-2.4 branch has the same problem, and therefore the same 
patch could/should be applied.
(The only difference is, that in  the linux-2.4 branch, this problem is 
not that easy to detect, because the BUG_ON macro is not used...)

Manfred




