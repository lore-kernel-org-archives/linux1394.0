From: Andrew Hogue <hogue@cs.yorku.ca>
Subject: Re: Hanging on dc1394_dma_multi_capture
In-Reply-To: <Pine.LNX.4.56.0308191339130.10778@nemesis.cs.yorku.ca>
Message-ID: <Pine.LNX.4.56.0308191437430.10778@nemesis.cs.yorku.ca>
References: <Pine.LNX.4.56.0308141502540.2333@nemesis.cs.yorku.ca> 
 <1060891904.23297.192.camel@dan>  <Pine.LNX.4.56.0308180844020.1517@nemesis.cs.yorku.ca>
  <Pine.LNX.4.56.0308180926360.1475@nemesis.cs.yorku.ca> <1061299913.31347.12.camel@dan>
 <Pine.LNX.4.56.0308191339130.10778@nemesis.cs.yorku.ca>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Aug 19 12:43:02 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

Hi,

I downloaded the latest version of the ieee1394 code from the svn
repository but isn't this version for the 2.5+ kernel?

My sysadmin doesn't want us to change to the 2.5+ kernel until 2.6 is up
and stable...  so ... is there a version of the ieee1394 code that is
compatible with the 2.4.21 kernel and fixes the root node problem?

Thanks,

-- Andrew


On Tue, 19 Aug 2003, Andrew Hogue wrote:

> Hi,
>
> > Just the obvious... is your root node cycle master capable?
>
> I just checked using gscanbus and it shows the root node as being my
> camera.  However, obviously the camera is not cycle master capable... thus
> nothing works... is there a fix for this since the attempt_root=1 option
> isn't used anymore... ?  Also, simply performing a bus reset doesn't
> change the configuration of the bus...
>
> Thanks,
>
> -- Andrew
>
>
> On Tue, 19 Aug 2003, Dan Dennedy wrote:
>
> > On Mon, 2003-08-18 at 09:29, Andrew Hogue wrote:
> >
> > > I can't grab any images even from a single camera, I'm using kernel
> > > 2.4.21, and the latest dc1394 code from cvs.... now the output from dmesg
> > > is :
> > >
> > > ieee1394: unsolicited response packet received - np
> >
> > As Time Evers pointed out, this is not a critical error. There was a
> > bugfix in a recent ieee1394 rev in our Subversion regarding this. I do
> > not know the details.
> >
> > > any ideas?
> >
> > Just the obvious... is your root node cycle master capable?
> >
> >
> >
>
>
> -------------------------------------------------------
> This SF.net email is sponsored by Dice.com.
> Did you know that Dice has over 25,000 tech jobs available today? From
> careers in IT to Engineering to Tech Sales, Dice has tech jobs from the
> best hiring companies. http://www.dice.com/index.epl?rel_code=104
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>



