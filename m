Subject: Re: [patch] rawiso buffer leak
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <EDA0386667E99A4CAC673109B023D2B65E1275@exnswn2-syd.nexus.csiro.au>
References: <EDA0386667E99A4CAC673109B023D2B65E1275@exnswn2-syd.nexus.csiro.au>
Message-Id: <1112817883.7324.19.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  6 13:07:04 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Keith.Bengston@csiro.au
Cc: linux1394-devel@lists.sourceforge.net

On Wed, 2005-04-06 at 15:03 +1000, Keith.Bengston@csiro.au wrote:
> Hi,
> 
> Below is a patch to fix a memory leak in the rawiso code. The leak
> shows up on busy systems when a long-running application uses
> libraw1394 to receive ISO packets. The symptom is that libraw394 stops
> delivering packets to the application.
[...]
> To test this patch by generating overflow on your system quickly,
> define the buffer size small in your application's call to
> libraw1394/raw1394_iso_recv_init(), 

Please help me reproduce the problem.
How low? For DV, it seems 775 is the minimum on my system.

> and disconnect the video to your capture card while capturing. If the
> card is like mine, it will generate about 1 second's worth of empty
> ISO packets before realising the video feed is gone, and the multitude
> of short packets, packed into a single kernel memory block, will be
> processed all at once and will overflow the receive buffer. If you 

I am pulling the analog video input from a datavideo DAC-2 DV converter.
I also tried toggling its input between component and s-video. I added a
diagnostic message to report on the dropped parameter of the rawiso
receive callback, and it is not reporting. What are you using?

I really want to be able to reproduce it and detect it because my
employer is running 24/7 injest servers using this stuff. While we
started in production only a couple of weeks ago, we have not yet run
into this problem. 

I have 2 other DV sources I will test with (Dazzle Hollwood DV bridge
and camcorder). And at work, we have some Canopus converters I can try
with next week.





