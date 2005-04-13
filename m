In-Reply-To: <1113452143.3449.80.camel@spiff>
Subject: Re: Camera Syncronization
Message-ID: <OF2FCF7EEE.B372A85F-ONC1256FE3.00223AE1-C1256FE3.00227CD0@gom.com>
From: T.Evers@gom.com
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 13 23:19:30 2005
Content-type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Damien Douxchamps <damien@douxchamps.net>
Cc: Andrew Hogue <hogue@cs.yorku.ca>, linux 1394 development list <linux1394-devel@lists.sourceforge.net>, linux1394-devel-admin@lists.sourceforge.net

We alwys use an old fashioned Analogue Oscilloscope,
set the timebase to whateever accuracy you want to see, then set the
cameras to a short exposure time and let them capture the oscilloscopes
display.
the images taken will reveal any lag (I caught some up to 1 microsecond,
you need a bright oscilloscope for that)
--
Mit freundlichen Gr=FC=DFen,
Dipl.-Ing. Tim Evers
GOM mbH
Braunschweig, Deutschland
(www.gom.com)

linux1394-devel-admin@lists.sourceforge.net wrote on 14.04.2005 06:15:43:

> Hi Andrew,
>
> On Thu, 2005-02-24 at 14:03 -0500, Andrew Hogue wrote:
> > Hi All,
> >
> > I was just wondering what methods or ideas people have about testing
> > synchronization between firewire cameras.
> >
> > i.e. how can you estimate the temporal difference between captured
frames
> > with multiple cams.
>
> This is an interesting question. We usually try to sync cameras but I
> wonder how one could check with software that they are indeed sync'ed.
>
> One hardware-oriented possibility is to use an external device. I
> recommend multiple LED bar-graphs: one for each digit. 7-seg displays
> are sometimes multiplexed and difficult to read. This is not a software
> solution but as it is recorded on the image you're really sure about
> what you get.
>
> I used this before and it works well. Best of all, it works with any
> camera of any kind (except maybe of the rolling shutter type) and with
> any OS ;-)
>
> Damien
>
> > Thanks for any advice,
> >
> > -- Andrew
> >
> >
> >
> > -------------------------------------------------------
> > SF email is sponsored by - The IT Product Guide
> > Read honest & candid reviews on hundreds of IT Products from real
users.
> > Discover which products truly live up to the hype. Start reading now.
> > http://ads.osdn.com/?ad_id=3D6595&alloc_id=3D14396&op=3Dclick
> > _______________________________________________
> > mailing list linux1394-devel@lists.sourceforge.net
> > https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> >
> --
>   _    Damien 'Takahara' Douxchamps, PhD
>  ('-   Post-doctoral investigator
>  //\   Image Processing Group, Nara Institute of Science and Technology
>  V_/_  http://chihara.aist-nara.ac.jp/
>
>
>
>
> -------------------------------------------------------
> SF email is sponsored by - The IT Product Guide
> Read honest & candid reviews on hundreds of IT Products from real users.
> Discover which products truly live up to the hype. Start reading now.
> http://ads.osdn.com/?ad_id=3D6595&alloc_id=3D14396&op=3Dclick
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel




