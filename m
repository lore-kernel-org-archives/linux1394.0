From: Take Vos <Take.Vos@vosgames.nl>
Subject: Re: Capture from multible cameras on same firewire card.
References: <200401162337.35976.Take.Vos@vosgames.nl> <1074473901.25851.317.camel@kino.dennedy.org>
In-Reply-To: <1074473901.25851.317.camel@kino.dennedy.org>
MIME-Version: 1.0
Message-Id: <200401190710.48348.Take.Vos@vosgames.nl>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan 18 22:12:02 2004
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Hello Dan,

> > I wish to make a capture program that records from 4 DV video cameras at
> > the same time. Or from those video<->DV transcoders.
> Hint: you need to set a field or two in the node's
> output plug control register (oPCR).
> Also, there is not enough bandwidth
> to capture 4 DV streams simultaneously because all DV devices I have
> come across operate at S_100. Trust me, it is not as simple as: FireWire
> is 400 MB/S and DV is ~25MB/s, so it will work.
Thank you this will help.

I've already started and found some things in dv1394d about plugging, it seems 
my Sony VX1000 atleast alows to set me these registers. But I haven't done a 
iso transfer yet.

I was thinking of using DataVideo DAC-100 to capture from color security 
cameras. Anyone know If they work at speeds above S_100?

Take Vos




