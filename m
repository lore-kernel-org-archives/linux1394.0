From: Andrew Hogue <hogue@cs.yorku.ca>
Subject: Re: Hanging on dc1394_dma_multi_capture
In-Reply-To: <1061299913.31347.12.camel@dan>
Message-ID: <Pine.LNX.4.56.0308191339130.10778@nemesis.cs.yorku.ca>
References: <Pine.LNX.4.56.0308141502540.2333@nemesis.cs.yorku.ca> 
 <1060891904.23297.192.camel@dan>  <Pine.LNX.4.56.0308180844020.1517@nemesis.cs.yorku.ca>
  <Pine.LNX.4.56.0308180926360.1475@nemesis.cs.yorku.ca> <1061299913.31347.12.camel@dan>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Aug 19 10:47:04 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

Hi,

> Just the obvious... is your root node cycle master capable?

I just checked using gscanbus and it shows the root node as being my
camera.  However, obviously the camera is not cycle master capable... thus
nothing works... is there a fix for this since the attempt_root=1 option
isn't used anymore... ?  Also, simply performing a bus reset doesn't
change the configuration of the bus...

Thanks,

-- Andrew


On Tue, 19 Aug 2003, Dan Dennedy wrote:

> On Mon, 2003-08-18 at 09:29, Andrew Hogue wrote:
>
> > I can't grab any images even from a single camera, I'm using kernel
> > 2.4.21, and the latest dc1394 code from cvs.... now the output from dmesg
> > is :
> >
> > ieee1394: unsolicited response packet received - np
>
> As Time Evers pointed out, this is not a critical error. There was a
> bugfix in a recent ieee1394 rev in our Subversion regarding this. I do
> not know the details.
>
> > any ideas?
>
> Just the obvious... is your root node cycle master capable?
>
>
>



