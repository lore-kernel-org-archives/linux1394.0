Date: Sun, 2 Aug 2009 18:09:19 +0200 (CEST)
From: Olivier Cloirec <olivier.cloirec@free.fr>
Message-ID: <1954426355.3503891249229358977.JavaMail.root@zimbra1-e1.priv.proxad.net>
In-Reply-To: <1482179355.3503421249229177297.JavaMail.root@zimbra1-e1.priv.proxad.net>
Subject: Re: nosy with PCILynx (not v2)
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Hi Jonathan,

Actually, it's likely to be a init issue in my ohci1394 module.
When I unload and reload it, it's OK, I will confirm later that it works too with libraw1394 2.x
For now, I'm grabbing more debug info from "ffado-test" and I will post it when done.

The powered off PCILynx adapter (or without nosy module) works as expected: OHCI sees 2 nodes that seems to be PCILynx adapter itself and the audio device.
However, when nosy is started, it only gets request packets from OHCI (when I do a ffado-test, or when I power on the audio device), not from the audio device so perhaps Hercules 16/12 fw devices doesn't deals great with PCILynx (cable or power problem as suggested earlier)?

Regards,
Olivier

> > I'm sorry, I was running raw1394 + ieee1394 + ohci1394 but ffado was 
> > compiled against libraw 2.0. That's a reason for the SPLIT_TIMEOUT set 
> > failure. Now this is ok with libraw 1.3. 
> 
> That's a little curious. I was under the impression that libraw1394 2.x 
> behaved the same as version 1.x when running on top of the old kernel stack. 
> My understanding was that libraw1394 2.x simply added the capability to use 
> the new kernel stack if it were available. In fact, I'm running libraw1394 
> 2.0.2 on my FFADO development system with the old firewire stack with no 
> obvious problems. I haven't noticed any SPLIT_TIMEOUT errors but then again 
> I haven't been actively looking for them either. 
> 
> Regards 
> jonathan 
> 



