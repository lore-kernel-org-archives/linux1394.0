Message-ID: <3E1CAB25.20806@maasdigital.com>
From: Dan Maas <dmaas@maasdigital.com>
MIME-Version: 1.0
Subject: Re: multiget/satget not working with latest revs?
References: <3E1C9CC8.1030401@keyww.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan  8 14:47:08 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

> I satget/multiget don't seem to be working with the latest revs (ieee 
> 740, libraw 100). I built with the latest multi-enable patch you had 
> given. Both satsend/multisend seem to work ok, but multiget/satget just 
> sit there. Just blocks on loop_iterate(). I'm doing the two cards 
> loopback thing.

I just re-downloaded the SVN code, applied multi-enable2.patch - 
everything works fine for me. (did you forget to tell one of the 
programs to use card #1 and the other to use card #0?)

> Also, satsend readily hangs when the packets get large. Using speed 4000 
> and packet size 2000 and channels 1 will tie it up pretty quickly (often 
> seems to get through 100+MB though, so I don't think its a single 
> buf_packets being exhausted). Again, seems to block indefinitely at the 
> loop_iterate() call. With more channels, it still seems to start 
> happening when the aggregate packet size is ~2000. Do you see the same 
> thing? I'm running an 800 Duron.

The only hangs I've been seeing are the "OHCI card bandwidth exceeded" 
ones (which is really a limitation of the OHCI hardware, although I 
should definitely add code to ohci1394 that detects this condition and 
returns an error rather than hanging the card!)...

Try running 'top' to see if you are maxing out your CPU...

Also, it would be helpful if you could send me an strace of one of these 
hangs, so I could see exactly what system call is hanging.

Thanks,
Dan




