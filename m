Subject: Re: Streaming Video to Disk
From: Justin Cormack <justin@street-vision.com>
In-Reply-To: <Pine.LNX.4.56.0310161549400.16557@nemesis.cs.yorku.ca>
References: <Pine.LNX.4.56.0310161549400.16557@nemesis.cs.yorku.ca>
Message-Id: <1066335730.2237.18.camel@lotte.street-vision.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 16 13:24:05 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Hogue <hogue@cs.yorku.ca>
Cc: 1394 <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-10-16 at 20:54, Andrew Hogue wrote:
> Hi all,
> 
> I was just wondering if anyone could help me out with a problem I'm
> having.  This may not be the appropriate forum, but I know many of you
> have extensive experience with firewire cameras and streaming data from
> them.
> 
> I'm using 3 firewire cameras at 640x480_yuv411 resolution at 15 fps.
> 
> What would be the best way to stream this data to disk?
> 
> Right now, I have 2 threads in a consumer/producer design using double
> buffering, however after sometimes if I need to flush the buffer to disk
> it takes a long time for the operating system to reschedule my threads...
> thus everything hangs while the I/O is being performed and I lose images
> which is a bad thing to happen....

Try to avoid using fsync, ie forcing a buffer flush. I find that Linux
doesnt like this much, and your overall throughput will be lower.

Then, unless you are writing all the frames from the 3 cameras to the
same file, write them to seperate disks. Disk seek performance is really
bad. (and so have 3 consumers in your case).

Also experiment. I just built write simulators/test code and tried
various methods of writing (different numbers of threads, direct io or
not etc). I wasnt terribly impressed by the write performance I got last
time I did this so I bought machines with more IO bandwidth and memory
bandwidth.

3x640x480x15 = 13MB/s should be easily doable. The last time I was doing
this I needed sustained 50MB/s. Next time I am looking at doing 90MB/s+.

Justin





