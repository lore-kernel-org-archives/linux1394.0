From: Andrew Hogue <hogue@cs.yorku.ca>
Subject: Re: Hanging on dc1394_dma_multi_capture
In-Reply-To: <Pine.LNX.4.56.0308180844020.1517@nemesis.cs.yorku.ca>
Message-ID: <Pine.LNX.4.56.0308180926360.1475@nemesis.cs.yorku.ca>
References: <Pine.LNX.4.56.0308141502540.2333@nemesis.cs.yorku.ca>
 <1060891904.23297.192.camel@dan> <Pine.LNX.4.56.0308180844020.1517@nemesis.cs.yorku.ca>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Aug 18 06:32:01 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

Hi again,

Okay, so I swapped ohci cards, and the unexpected PCI resource length of
1000! message has disappeared.  However, the unsolicited response packet
is still there and I've even taken the hub out of the equation.

I can't grab any images even from a single camera, I'm using kernel
2.4.21, and the latest dc1394 code from cvs.... now the output from dmesg
is :

ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[10]  MMIO=[ec000000-ec0007ff]  Max Packet=[2048]
ieee1394: Device added: Node[00:1023]  GUID[0814436000000218]  [Unknown]
ieee1394: Host added: Node[01:1023]  GUID[0814435700001cc1]  [Linux OHCI-1394]
ieee1394: unsolicited response packet received - np
ieee1394: contents: ffc10020 ffc06000 00000000 8411098b
video1394: Installed video1394 module


any ideas?

-- Andrew


On Mon, 18 Aug 2003, Andrew Hogue wrote:

> Hi,
>
> I was just going to try a single camera this morning, but for some reason
> now it hangs immediately, the cameras are visible, they are initialized
> but they will not send back any image...
>
> I also noticed a strange message in dmesg when booting up:
>
> ohci1394_0: Unexpected PCI resource length of 1000!
> ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[10]  MMIO=[ec000000-ec0007ff]  Max Packet=[1024]
> ieee1394: Device added: Node[00:1023]  GUID[0814436000000218]  [Unknown]
> ieee1394: Device added: Node[01:1023]  GUID[08144360000001f3]  [Unknown]
> ieee1394: Device added: Node[02:1023]  GUID[081443600000036a]  [Unknown]
> ieee1394: Host added: Node[03:1023]  GUID[00d0f5200800aa01]  [Linux
> OHCI-1394]
> ieee1394: ConfigROM quadlet transaction error for node 06:1023
> ieee1394: unsolicited response packet received - np
> ieee1394: contents: ffc30020 ffc26000 00000000 84112aa7
> ieee1394: unsolicited response packet received - np
> ieee1394: contents: ffc30020 ffc06000 00000000 84112aa7
> ieee1394: unsolicited response packet received - np
> ieee1394: contents: ffc30020 ffc16000 00000000 84112aa7
> video1394: Installed video1394 module
>
>
> The ohci message at the beginning worries me, as does the unsolicited
> response packet.  I'm guessing though that the unsolicited response packed
> is due to the fact that I'm using a firewire hub and this shouldn't be an
> issue correct?
>
> -- Andrew
>
>
>
> On Thu, 14 Aug 2003, Dan Dennedy wrote:
>
> > No, not here, but I am only using one camera at a time unless
> > specifically testing multicam support. Have you seen this with a single
> > cam as well?
> >
> > On Thu, 2003-08-14 at 15:08, Andrew Hogue wrote:
> > > Hi all,
> > >
> > > Has anyone experienced hanging after some time when calling
> > > dc1394_dma_multi_capture repeatedly?
> > >
> > > I am using kernel version 2.4.21 and the latest libdc1394 .  I have 3
> > > IIDC cameras connected to the bus and am displaying the images using
> > > openGL.
> > >
> > > The problem I'm having right now is that after some time which is
> > > unpredictable it seems to hang indefinitely when trying to capture
> > > images from the cameras.  Typically it happens between 5000 and 20000
> > > captured frames but seems totally random.
> > >
> > > Any ideas?
> > >
> > > -- Andrew
> > >
> > >
> > >
> > >
> > > -------------------------------------------------------
> > > This SF.Net email sponsored by: Free pre-built ASP.NET sites including
> > > Data Reports, E-commerce, Portals, and Forums are available now.
> > > Download today and enter to win an XBOX or Visual Studio .NET.
> > > http://aspnet.click-url.com/go/psa00100003ave/direct;at.aspnet_072303_01/01
> > > _______________________________________________
> > > mailing list linux1394-devel@lists.sourceforge.net
> > > https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> >
> >
> >
> > -------------------------------------------------------
> > This SF.Net email sponsored by: Free pre-built ASP.NET sites including
> > Data Reports, E-commerce, Portals, and Forums are available now.
> > Download today and enter to win an XBOX or Visual Studio .NET.
> > http://aspnet.click-url.com/go/psa00100003ave/direct;at.aspnet_072303_01/01
> > _______________________________________________
> > mailing list linux1394-devel@lists.sourceforge.net
> > https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> >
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



