Message-ID: <3F4B3CA5.9020905@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: libraw1394: allocating ARM buffer with vmalloc (Re: libraw1394
 release coming)
References: <3F49D2BA.2060009@ict.tuwien.ac.at> <966.1061878315@www47.gmx.net>
In-Reply-To: <966.1061878315@www47.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Aug 26 07:18:34 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

a.neundorf-work@gmx.net wrote:
> Ok. Here is the mail I mentioned: 
> http://sourceforge.net/mailarchive/message.php?msg_id=5055683 

Although this does not provide exactly the same information I got from 
"Linux Device Drivers", it also suggests, that the limit for a switch 
between kmalloc and vmalloc should be rather in the range of the size of 
one page then at 128 kb.
Anyway, I think using vmalloc always is OK here and keeps the code simple.

Manfred




