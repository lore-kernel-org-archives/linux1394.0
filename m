Message-ID: <3E8232C2.6090707@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: FireWire Help
References: <3E81E48F.6040203@keyww.com> <NDBBLGIKBJENLAMOLFHGMEEIBLAB.mknecht@controlnet.com> <20030326170530.C27340@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 26 15:09:01 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Mark Knecht <mknecht@controlnet.com>, linux1394-devel@lists.sourceforge.net

Dan Maas wrote:
> * Mark Knecht (mknecht@controlnet.com) wrote:
>  >    I think it will be a common question as the weeks and months drift by
>  > with more people asking for this sort of thing. Is there an application
>  > supplied on the Linux1394.org web site that could just do this for 
> people?
>  > (I'm pretty sure there isn't, but think it would be great if there was.)
> 
> How about a simple UNIX pipe/netcat-like program? We could bundle it with
> libraw1394. Something like this (hypothetical):
> 
> cat <whatever> | xmit1394
> 
> and on the other end:
> 
> recv1394 | <whatever>
> 
> You could even get fancy and use a named pipe, so programs could
> transmit and receive by opening a file:
> 
> mknod /dev/xmit1394 p
> mknod /dev/recv1394 p
> xmit1394 < /dev/xmit1394 &
> recv1394 > /dev/recv1394 &
> 
> then open("/dev/recv1394") would give a file descriptor that receives
> from the bus; same for transmit.
> 
> In fact, if you want to get REALLY fancy, you could pipe the I/O to
> pppd, and send TCP/IP over 1394 without even touching eth1394 :) :)
> 
> I've already got 90% of the code to do this with rawiso. Maybe I can
> cook something up tonight.

I like both of these ideas. Dan's idea would be just so easy too. 
satsend/satget, multisend/multiget, howdysend/howdyget; all of these did 
this basic sort of thing. It's just a matter of reading/writing from 
fd's instead of patterns. tftp aka 1394ftp comes to mind. :)

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




