Subject: Re: DMA problem with OHCI and TI TSB12LV26 Controller
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <3DC569BC.4000804@cs.unc.edu>
References: <3DC569BC.4000804@cs.unc.edu>
Message-Id: <1036350825.23448.64.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov  3 11:21:02 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Justin Hensley <hensley@cs.unc.edu>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Sun, 2002-11-03 at 13:23, Justin Hensley wrote:
>
> video 1394 interface) without a problem.  If I to run with for cameras 
> in DMA mode (using the video1394 interface) the forth camera fails with:
> 
> (dc1394_capture.c) VIDEO1394_LISTEN_CHANNEL ioctl failed!
> 
> the following message appears on the console:
> 
> video1394_0: No DMA contexts available
> video1394_0: Couldn't allocate ir context
[...]
> Looking at the data sheet for the TSB12LV26 controller, I believe that 
> it is supposed to have 4 DMA recieve channels (n=0, 1, 2, 3)

raw1394 reserves one of the contexts, so video1394 is left with three.
You might be able to modify your copy of linux1394 to disable raw1394's
IR context allocation.
 
> On another note, video1394 fails to return vaild data if you have a 
> machine with more than 1GB of memory (our machines have 2GB, so we've 
> had to add a boot time kernel option to artifically limit the amount 
> memory that the system sees)

This is a reported problem, but I don't have a 1GB machine to help debug
this, and I don't the potential source of the bug to even begin.





