Message-ID: <1061547370.3f45ed6a7f8cb@webmail.cheapnet.it>
From: mauri@pop.cheapnet.it
Subject: Re: Troubles with libcam1394
References: <1061472711.3f44c9c790861@webmail.cheapnet.it> <1061485092.663.7.camel@dan> <1061492166.3f4515c60b09e@webmail.cheapnet.it> <20030822.103529.88471845.yosimoto@limu.is.kyushu-u.ac.jp>
In-Reply-To: <20030822.103529.88471845.yosimoto@limu.is.kyushu-u.ac.jp>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug 22 03:17:33 2003
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hiromasa YOSHIMOTO <yosimoto@limu.is.kyushu-u.ac.jp>
Cc: linux1394-devel@lists.sourceforge.net

Dear Mr. YOSHIMOTO,

thank you for your patch: now the snapshot works fine.

I'm actually having two other troubles:

1)
The first is with the camera ID: as you can see it seems like the id is 
corrupted. I remind you that I'm using Unibrain Fire-I webcams for testing 
purpose; see http://www.unibrain.com

linux:~/test # cam1394 -I
 camera id: 408021862057 ch: 0 640x480 YUV(4:2:2)@7.5fps 100Mbps
linux:~/test # cam1394 -S 408021862057
cam1394.cc(409) not found camera which id is 2147483647

What's wrong here?

2)
The camera seems not to "stop" when I send the command "cam1394 -P".
The Fire-I has got a led on it that is green when the camera has to be started 
(is paused) and orange when the camera is 

working. The led never change of color after sending a "cam1394 -P".
This is a problem 'cause it looks like it is not possible to reset the camera.
In some cases I've had the camera stalled, and even rebooting the PC didn't 
change the color of the orange led. This 

blocked the camera that became unusable. The only way to unblock it was to 
unplug the firewire cable.

Is this a bug or not?

3)
Just a question: is it normal that it takes about half a second to have a 
frame saved on disk?

linux:~/test # time cam1394 -O --filename=./test4.ppm

real    0m0.645s
user    0m0.100s
sys     0m0.000s

Can it be faster or is it impossible?

Take your time for replying.
Thank you in advance.

Alessandro Mauri

Scrive Hiromasa YOSHIMOTO <yosimoto@limu.is.kyushu-u.ac.jp>:

>  Dir list,
>  I'm the author of the libcam1394.
> 
>  mauri@pop.cheapnet.it  wrote: 
> 
> > I tried to contact the author of libcam1394 some weeks ago, but got no
> answer.
> 
>  I must apologize for the delayed reply.
> 
>  I'm very busy and forgot that the '-O' option has not been implemented
> yet.
>  Last night, I've implemented the option and uploaded libcam1394-0.1.7.tar.gz
> 
>  to my web site;
>  http://limu.is.kyushu-u.ac.jp/~yosimoto/ieee1394/
> 
>  With this version, you can get one ppm-file as follows.
>  $ cam1394 -O --filename=foo.ppm 
> 
>  If you have any other questions, please feel free to email me.
>  I'll reply as soon as possible...
> 
>  thanks,
> -- 
>  Hiromasa YOSHIMOTO  http://limu.is.kyushu-u.ac.jp/~yosimoto/
> 





