From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: Jack Audio/MIDI/mLAN stuff - conversations here?
Message-ID: <NDBBLGIKBJENLAMOLFHGAEAFBJAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <1046381486.21708.2051.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 27 13:43:01 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Bob Ham <rah@bash.sh>
Cc: Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

> > > 1) Using the OHCI controller to generate and audio clock for
> Jack and Alsa
> > > when the machine has no sound card.
> >
> > Sounds like the right way to go.
>
> I'd recommend trying to stay away from anything too OHCI specific.  Many
> embedded devices will not have a PCI bus so they will have to use a
> non-OHCI chip.
>
> Just my $0.02.
> --
Good point, however my personal focus is on the Pro Audio side where I would
like to distribute processing takes for real-time audio across multiple PCs.
I think in that specific application depending on OHCI controllers is a
reasonable minimum requirement.

For building embedded devices around the code, I completely agree, it's not
the best solution.

We need to pick our application space...





