Message-ID: <3F4A2636.4040200@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: libraw1394: inconsistent data types
References: <3F48F13A.4050201@ict.tuwien.ac.at> <17755.1061792355@www18.gmx.net>
In-Reply-To: <17755.1061792355@www18.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Aug 25 10:35:02 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net

a.neundorf-work@gmx.net wrote:
> Very nice :-) 
>  
> Btw. could you please also have a look at the patches from Alexander Unrau ?
> 
> http://sourceforge.net/mailarchive/message.php?msg_id=4308325 
> http://sourceforge.net/mailarchive/message.php?msg_id=4279040 

A few comments:
1) The patches are a bit old now, and do not apply cleanly anymore. I do 
not think, that we need the LARGE_BUF argument, because with the patch I 
commited, we support large buffers without a special argument.

2) Alexander Unrau's patch was intended for linux-2.4. I will for sure 
not commit such new features to the linux-2.4 branch, because I am 
afraid Ben would shoot me, if I did :-). We can only do it on trunk.

3) raw1394 traditionally does not use ioctl system calls, but does 
everything via write and read system calls (well, rawiso actually 
introduced an exception, but everything else still uses read/write). Of 
course we could discuss, whether this is good and we might convert some 
(most or all) operations to ioctl. But for now I would prefer, that the 
new functions are called via write instead of ioctl, because this fits 
more into the current architecture of raw1394.

4) Maybe we should split the patch into two parts: I think the 
set_buf/get_buf is much less invasive and could easily applied. The 
memory mapping stuff might require a bit more discussion.

Since I have no commit access to libraw1394, I could only commit the 
kernel part. Therefore this should be done by somebody else. But 
concerning the get_buf/set_buf stuff, I would support applying it (after 
the patch was adapted to use the write system call like the other 
libraw1394 functions do). For the mmap stuff I must take a closer look 
at the code.

Manfred




