From: Andrew Hogue <hogue@cs.yorku.ca>
Subject: Re: Hanging on dc1394_dma_multi_capture
In-Reply-To: <1061299913.31347.12.camel@dan>
Message-ID: <Pine.GSO.4.56.0308191202220.576@jun09.cs.yorku.ca>
References: <Pine.LNX.4.56.0308141502540.2333@nemesis.cs.yorku.ca> 
 <1060891904.23297.192.camel@dan>  <Pine.LNX.4.56.0308180844020.1517@nemesis.cs.yorku.ca>
  <Pine.LNX.4.56.0308180926360.1475@nemesis.cs.yorku.ca> <1061299913.31347.12.camel@dan>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Aug 20 01:48:06 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

Hi,

> Just the obvious... is your root node cycle master capable?

How would I check that?  I have put attempt_root=1 on the line when
ohci1394 is insmod'ed but in a previous email someone has stated that this
doesn't do anything anymore since the bug was fixed...

I only have a single camera connected to the ohci card and nothing else on
the firewire bus... I'm guessing that the computer or ohci card is cycle
master capable and this should be the root node right?

-- Andrew


On Tue, 19 Aug
2003, Dan Dennedy wrote:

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
>
> -------------------------------------------------------
> This SF.Net email sponsored by: Free pre-built ASP.NET sites including
> Data Reports, E-commerce, Portals, and Forums are available now.
> Download today and enter to win an XBOX or Visual Studio .NET.
> http://aspnet.click-url.com/go/psa00100003ave/direct;at.aspnet_072303_01/01
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>



