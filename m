Message-ID: <48B4FFA3.7010101@s5r6.in-berlin.de>
Date: Wed, 27 Aug 2008 09:17:55 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 3/3] firewire: Consolidate packet-per-buffer payloads
References: <1219726887.9741.32.camel@pisces.mit.edu>	<1219727449.9741.42.camel@pisces.mit.edu>	<48B4811F.7010105@s5r6.in-berlin.de>	<1219792366.8337.4.camel@dmoore.corp.google.com>
	<20080826235440.GA24845@student.math>
In-Reply-To: <20080826235440.GA24845@student.math>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Kyle Spaans wrote:
> With regards to testing, I've got an older Abit NF7-S based nForce 2 system,
> a 6-6 pin firewire cable, and an Apple G4 Powerbook. I don't have any other
> kinds of firewire devices. Would I still be able to test those patches?
> 
> Oh, wait, or are those patches for the newer driver stack? In which case I
> guess I would have to get firewire working first. :P

Indeed, nForce 2 doesn't work yet.  My hope is that (a) I will have the 
spare time to fix fw-ohci for my ALi controller someday and (b) this 
will bring us also closer to a fix for nForce 2.  They appear to have 
similar issues.

PowerBooks should work.  Although if you have a 1st generation G4 PB 
with Uninorth v1 controller, there may still be one or another bug (or 
missing or wrong quirk workaround) which I wasn't able to fix because my 
own TiBook has a damaged PHY, hence never gets further than the first 
self ID complete event.

I believe I saw somebody reporting problems with an aluminum PowerBook a 
while ago on Red Hat's bug tracker but I don't know if that's current. 
If there are still problems with Titanium or Aluminum PowerBooks, we 
would need a report (and then ideas and time for fixing it, together 
with the reporter).

Now, if you wanted to test David's iso reception code and had only two 
PCs but no other isochronous capable FireWire hardware, then it would of 
course be necessary that both PCs actually work with fw-ohci, plus one 
of them needs to be used for isochronous transmission in the test.  Iso 
transmit however is almost untested as yet, hence it is not unlikely 
that bugs pop up in the transmit path (anywhere from fw-ohci through 
fw-core through libraw1394 and even libraries or apps on top of it).

I have to say I haven't taken the time to set up a test regime for iso 
transmit myself yet.
-- 
Stefan Richter
-=====-==--- =--- ==-==
http://arcgraph.de/sr/



