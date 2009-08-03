From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200908030131.n731V8d8017716@mercury.physics.adelaide.edu.au>
Subject: Re: nosy with PCILynx (not v2)
Date: Mon, 3 Aug 2009 11:01:08 +0930 (CST)
In-Reply-To: <303601818.3510541249232972411.JavaMail.root@zimbra1-e1.priv.proxad.net>
	from "Olivier Cloirec" at Aug 02, 2009 07:09:32 PM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olivier Cloirec <olivier.cloirec@free.fr>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

Hi Olivier

> The powered off PCILynx adapter (or without nosy module) works as
> expected: OHCI sees 2 nodes that seems to be PCILynx adapter itself and
> the audio device.

Hmm, interesting.  I guess that rules out dry joints on the circuit board.

> However, when nosy is started, it only gets request packets from OHCI
> (when I do a ffado-test, or when I power on the audio device), not from
> the audio device

Out of interest, what if you load the nosy module but don't start nosy-dump. 
Do things work then?

> so perhaps Hercules 16/12 fw devices doesn't deals great with PCILynx
> (cable or power problem as suggested earlier)?

Maybe.  It's certainly a strange situation.

> Some tests with debug info: 
> For each test, I did a ffado-test ListDevices ; ffado-test Discover ; ffado-test --verbose=8 Discover and I add a nosy dump if possible.
> (1) Audio -- PCILynx -- OHCI (PCILynx unpowered) 
> (2) Audio -- PCILynx -- OHCI (on the same host / no module for PCILynx)
> (3) Audio -- PCILynx -- OHCI (on the same host / nosy module for PCILynx)
> (4) Audio -- OHCI
> 
> (1), (2), (3) seems to have the same behavior.

Sorry, I'm a bit confused here.  From what I understand from the previous
comments, situations (1) and (2) did in fact work (in that the software
running the OHCI was able to see the audio device) while (3) did not.  But
now you're saying that all 3 have the same behaviour.  I don't have time to
look at the outputs in detail yet - I might get to that this evening. 
Perhaps that provides the clarification that I'm missing.

One other thing - when you talk about OHCI "on the same host" what do you
mean?  Do you have the OHCI and PCILynx fitted to the same physical PC?  I
don't know how that might go - it's not something I've tried.

> If I do a test like Audio -- OHCI -- PCILynx, I get a merge of (4) and (3)

I don't know what this means but I suspect the debug messages might shed
more light on this.

> Hope that helps somewhat. Since I'm more a IEEE1394 "user" than developer,
> perhaps, I could move to a ffado subject as suggested?

Since we've gone so far here I'm happy to keep things here unless Stefan
would prefer it be moved to keep noise down on the ieee1394 list.

Regards
  jonathan



