Mime-Version: 1.0 (Apple Message framework v619)
Message-Id: <A95D9148-14CC-11D9-B1A4-003065DBFE3C@dbengines.com>
From: John Galloway <jrg@dbengines.com>
Subject: iSight Vs EPIA VIA MII-10000 issue resolved: less good cable
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct  2 16:51:09 2004
Content-Type: text/plain; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

I can not fricken believe this (both that I didn't think of it
before and that this is IT).  The one item that I did not check
between comparing my PC config to the mini-itx config was the
cable.  This cable DOES work fine with other devices and
systems (its one of those little retractable things), it runs
the camera fine on my Mac.  My guess is that this is a noise
issue, and moving to the std Apple supplied cable lets it work
on the mini-itx box as well.  You also have to be very careful
to solidly plug in the plugs on this camera, but I was aware
of that before.  amazing. I wouldn't be surprised if the mini-itx
config is nosier (RFI wise) then the PC or mac, but still it just
did not occur to me to try a different (known working) cable.
But at least glad it did dawn on me eventually (wow, 2 months
is a long time to take to track down a cable problem, color
me happy but embarrassed).

So now on to all the other things that I expected to be a
little difficult (just getting the camera to work at all
was not supposed to be one of them, so maybe the universe
will even out and all this will be a snap! :-)

1) Anyone know where to get the v4l loopback module for
2.6.8 so coriander can export a v4l interface?

1a) Or is there a IIDC->v4l lib/app other than coriander?

1b) Or is there a version of ohphone (or another H323 app) that
can read from an IIDC camera directly rather than expecting
a v4l feed?

2) Anyone have sound working on an iSight under Linux (ok ok
that was just too much to ask in one posting... :-).
   -jrg




