Message-ID: <429236AD.7020806@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Rules for Dropping packages?
References: <200505151708.46087.matthias@php-site.de> <720.1116865569@www28.gmx.net>
In-Reply-To: <720.1116865569@www28.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 23 13:04:25 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Matthias <t-stop@gmx.de> wrote:
[...]
 >> I wrote a patch to raw1394.c that restricts the incomming
 >> packages to some amount of packages in my current case it is 32 MB.

About package dropping: It seems to me that this contradicts the 
principle about the kernel implementing only mechanisms, not policy. 
Moreover, I don't understand why anybody would drop packets from 
asynchronous transactions. After all their whole point is guaranteed 
delivery. Doesn't the link layer controller already take care of 
situations when software doesn't supply receive buffers in time?

 >> I used almost the same package dropping mechanism as the isochronous
 >> transfer. Actually, I think we don't have any chance to workaround
 >> this problem as to drop some packages otherwise PC may lock up in
 >> some cases. It's not a real lock up but a statical swapping to disk.
 >> The only way to get out of this is to unplug the device and to wait
 >> until the data was read back ;) I don't think it is good in all
 >> cases.

Do you mean that the receive buffer automatically grows as packets 
arrive? As far as I understand the matter, only your application program 
would be able to resize the buffer. But I may be mistaken, not being a 
libraw1394 user myself.

[...]
> Attached you will find a patch that contains the package dropping
> for asynchronous packages and my old _DISABLE_SPIN_LOCK patch. I found that
> on Hyperthreading and SMP-systems this patch is essential to work without
> complete lockup.
[...]

What does lock up --- the kernel or a userspace application?

Has the patch already been discussed in another thread? I don't find any 
earlier thread about it in the archive.

I am not familiar with the guts of the raw1394 driver, but I highly 
doubt that the fix would be to simply omit the locking. Rather, hunt 
down the calls that lock each other up and reconsider their access logic.

If a userspace application hangs, make sure that it does not use the 
same handle from libraw1394 in different threads. (Or has this been 
changed in libraw1394 in the meantime?)
-- 
Stefan Richter
-=====-=-=-= -=-= =-===
http://arcgraph.de/sr/



