Message-ID: <4A20EAB7.7050806@s5r6.in-berlin.de>
Date: Sat, 30 May 2009 10:13:43 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: question
References: <f5ed160d0905291533l276d1368h896aca8554da8876@mail.gmail.com>
	<f5ed160d0905291547n2c249da2x87c806318d18ff7b@mail.gmail.com>
In-Reply-To: <f5ed160d0905291547n2c249da2x87c806318d18ff7b@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Michael Williamson <michael.h.williamson@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

Michael Williamson wrote:
> I am trying to use the libdc1394 with an industrial Firewire camera
> on kernel 2.6.27.24-170.2.68.fc10.i686 with the modules
> 
>   firewire_ohci          22532  0
>   firewire_core          35616  1 firewire_ohci
> 
> and the "/dev/fw*" device files. It gets into a state where it hangs
> trying to dequeue a image, using my own program or the dc1394 example
> program "grab_gray_image.c",

I think you should ask on libdc1394-devel instead (subscription 
required).  I believe this is an issue with a known solution but I can't 
remember what it was about.

> and generates a syslog message:
> 
>  kernel: firewire_ohci: context_stop: still active (0x40000451)

This message is normal.  Only if you get ten of these messages at once, 
then it would be a problem.  Otherwise, the DMA context has been stopped 
just fine.  (From Linux kernel 2.6.29 on, this log noise does no longer 
appear.  Only actual errors in stopping a context will be logged and 
expressly shown as an error.)
-- 
Stefan Richter
-=====-==--= -=-= =-===
http://arcgraph.de/sr/



