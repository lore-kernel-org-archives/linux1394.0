Message-ID: <1062077296.3f4e03704810a@webmail.cheapnet.it>
From: mauri@pop.cheapnet.it
Subject: Re: Troubles with libcam1394
References: <1061492166.3f4515c60b09e@webmail.cheapnet.it> <20030822.103529.88471845.yosimoto@limu.is.kyushu-u.ac.jp> <1061547370.3f45ed6a7f8cb@webmail.cheapnet.it> <20030827.185219.78706460.yosimoto@limu.is.kyushu-u.ac.jp>
In-Reply-To: <20030827.185219.78706460.yosimoto@limu.is.kyushu-u.ac.jp>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug 28 06:29:10 2003
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hiromasa YOSHIMOTO <yosimoto@limu.is.kyushu-u.ac.jp>
Cc: linux1394-devel@lists.sourceforge.net

At first I want toi thank you Mr. Yoshimoto for fixing the bug concerning the 
camera ids.
 
>  I think all 1394-based camera has same problem and I don't know way except
> unpluging the cabel.
>  But you may be able to avoid this proble using '--speed' option as
> follows,

Unibrain said that the problem is not on the camera itself. I can confirm 
it 'cause under windows it works fine: you can "power on" and "power off" the 
camera through their Microsoft Windows software called Fire-I.

Can it be a bug of the libdc1934 or the ieee1394 driver?

Best Regards,
Alex


Scrive Hiromasa YOSHIMOTO <yosimoto@limu.is.kyushu-u.ac.jp>:

>  Dear list,
> 
>  mauri@pop.cheapnet.it  wrote: 
> 
> > 1)
> > The first is with the camera ID: as you can see it seems like the id is 
> > corrupted. I remind you that I'm using Unibrain Fire-I webcams for testing
> 
> > purpose; see http://www.unibrain.com
> > 
> > linux:~/test # cam1394 -I
> >  camera id: 408021862057 ch: 0 640x480 YUV(4:2:2)@7.5fps 100Mbps
> > linux:~/test # cam1394 -S 408021862057
> > cam1394.cc(409) not found camera which id is 2147483647
> > 
> > What's wrong here?
>  
>  It is stupid bug of the cam1394.  I put new version on my web page,
> 
> http://limu.is.kyushu-u.ac.jp/~yosimoto/download/1394/libcam1394-
0.1.8rc1.tar.gz
>  
>  By the way, when you use only one camera, you do not have to specify the
> id.
> 
> > 2)
> > The camera seems not to "stop" when I send the command "cam1394 -P".
> > The Fire-I has got a led on it that is green when the camera has to be
> started 
> > (is paused) and orange when the camera is 
> > 
> > working. The led never change of color after sending a "cam1394 -P".
> > This is a problem 'cause it looks like it is not possible to reset the
> camera.
> > In some cases I've had the camera stalled, and even rebooting the PC didn't
> 
> > change the color of the orange led. This 
> > 
> > blocked the camera that became unusable. The only way to unblock it was to
> 
> > unplug the firewire cable.
> > 
> > Is this a bug or not?
> 
>  I think all 1394-based camera has same problem and I don't know way except
> unpluging the cabel.
>  But you may be able to avoid this proble using '--speed' option as
> follows,
> 
>  $ cam1394 --speed=2 -S
> 
> > 3)
> > Just a question: is it normal that it takes about half a second to have a
> 
> > frame saved on disk?
> > 
> > linux:~/test # time cam1394 -O --filename=./test4.ppm
> > 
> > real    0m0.645s
> > user    0m0.100s
> > sys     0m0.000s
> > 
> > Can it be faster or is it impossible?
> 
>  You seems to have to write your custom application.
>  I wrote some documents for programmer who uses libcam1394, but all of them
> are written in Japanese.
>  So if you will write the application which use the 1394-based camera, I
> recommend you the libdc1394. 
> -- 
>  Hiromasa YOSHIMOTO  http://limu.is.kyushu-u.ac.jp/~yosimoto/
> 





