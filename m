Message-ID: <4253A8AD.9000507@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [patch] rawiso buffer leak
References: <EDA0386667E99A4CAC673109B023D2B65E1275@exnswn2-syd.nexus.csiro.au>
In-Reply-To: <EDA0386667E99A4CAC673109B023D2B65E1275@exnswn2-syd.nexus.csiro.au>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  6 02:15:52 2005
Content-Type: text/plain; charset=windows-1252; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Keith.Bengston@csiro.au
Cc: linux1394-devel@lists.sourceforge.net

>To test this patch by generating overflow on your system quickly, define the buffer size small in your application's call to libraw1394/raw1394_iso_recv_init(), and disconnect the video to your capture card while capturing. If the card is like mine, it will generate about 1 second's worth of empty ISO packets before realising the video feed is gone, and the multitude of short packets, packed into a single kernel memory block, will be processed all at once and will overflow the receive buffer. If you reconnect the video feed, you will get no more captured video, because the buffers have leaked their entire memory allocation. Sometimes you need to disconnect the video a couple of times to leak enough memory to stop the capture.
>  
>
I have seen such a problem too when using small buffer sizes with the 
BeBoB audio device. Apparently there is some minimal buffersize (about 
200 packets) in order for the ISO receive stuff to work.

I'll try and see if this patch solves my problem.

Pieter



