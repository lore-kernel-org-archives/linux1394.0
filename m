Message-ID: <416D6308.4090203@controlnet.com>
From: Mark Knecht <mknecht@controlnet.com>
MIME-Version: 1.0
Subject: Re: multiple cameras on firewire
References: <ckjjlq$kk6$1@sea.gmane.org> <45592.64.6.108.100.1097684816.squirrel@www.dennedy.org>
In-Reply-To: <45592.64.6.108.100.1097684816.squirrel@www.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 13 10:18:05 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dan@dennedy.org
Cc: m.evans@rdg.ac.uk, linux1394-devel@lists.sourceforge.net

dan@dennedy.org wrote:
>>Is is possible to connect multiple cameras on firewire? My computer has
>>two connections, I have two cameras, and I'd like to start exploring
>>some work with stereo, so being able to connect two cameras would be
>>useful.
>>
>>I can currently use one with the software I've written to date (based
>>off of code written by a previous member of our research group), but
>>now want to tweak that to make use of more than one camera. I've seen
>>one suggestion that I need to change the channel that the camera uses,
>>if this is the case, how does one go about doing this?
> 
> 
> get libavc1394 from CVS, run test/plugreport and send the result here. If
> so, I can point you to maybe some minor mods to make in test/plugctl.c to
> instruct the device.
> 
>>If it's of any consequence, the cameras are Canon MV1 mini-DV
>>camcorders with DV out across firewire. Connecting one was easy enough,
>>but I'm not clear on how to connect two, hence this post.
>>
> 
> There seems to be growing interest in this with respect to DV cameras
> because I respond to this a fair amount on the forums at the Linux DV
> site:http://kino.schirmacher.de/dcforum/dcforum?az=show_topic&forum=102&topic_id=914&mesg_id=914&page=
> A couple of cameras I tried did not permit it, but I have not heard from
> others regarding their cameras. OTOH, I know most analog-DV converter
> boxes do support it!
> 
There should be no technical 1394 reason that it cannot be done. I've 
done it with a small camera design we did at Phoenix in 1997. That said 
there are a number of things people have to watch out for:

1) Many small cameras are bus powered. Make sure that you supply power 
either through your PC or through a powered hub.

2) Many small, cheap, badly designed cameras transmit on a specific 
hardwired Iso channel. You cannot put two of these cameras on the same 
bus as they step on each other. At a minimum the camera much allocate an 
Iso channel of it's own.

3) Depending on the resolution and frame rate of the camera you may run 
out of bus bandwidth so start small and work your way up.

I just got Kino working for the first time last week. At least I Was 
able to get live video across the bus. Haven't done anythign else with 
it, but I was impressed that it came up so easily.

Have fun,
Mark



