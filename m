Message-ID: <3DB9A1E8.5020009@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: libraw1394 branches
References: <1035408874.13377.14.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 25 12:57:06 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Dan Dennedy wrote:
> I merged the weihs branch of libraw1394 into trunk and created a new
> branch of libraw1394 for rawiso. Let me know if you run into problems. 

Fine. I hope, that during the next week I will have time to test both 
trunks of linux1394 and libraw1394. I am very interested, if the merge 
was successful...

> BTW, I noted that Manfred Weihs modified Makefile.am to distribute
> kernel-raw1394.h upon installation.

I do not remember the reason, why I did that. Maybe it just found by 
accident its way into the patch.
So I do not insist on that change. If the result of the discussion is, 
that this is a good idea, then it should be included, otherwise not.
Anyway, in the long term it should rather find its way into 
/usr/include/linux/raw1394.h. And to make distributors put it there, it 
should go into /usr/src/linux/include/linux/raw1394.h
That would probably be better than distributing it together with a user 
space library (whereas it in fact is a kernel header).

Manfred




