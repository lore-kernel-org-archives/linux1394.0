Message-ID: <44C5F85B.3060609@s5r6.in-berlin.de>
Date: Tue, 25 Jul 2006 12:54:19 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Raw1394 1394b 800Mbit/s Speed limitation?
References: <200607250005.k6P05gow004994@auster.physics.adelaide.edu.au>
In-Reply-To: <200607250005.k6P05gow004994@auster.physics.adelaide.edu.au>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: linux1394-devel@lists.sourceforge.net

Jonathan Woithe wrote:
>>BTW, some people reported that IT has been broken since Linux 2.6.13.
>>Linux 2.6.12 was the last kernel that worked for them. Nobody hunted
>>this bug down yet.
> 
> FYI Iso transmit seems to work fine for me under 2.6.16 and 2.6.17, and I
> *think* it's been ok even earlier than that.  I use it regularly as part of
> driver development for a firewire audio interface I'm working on in
> collaboration with the freebob guys.  However, one thing I did notice very
> early on was that iso transmit was unreliable when using libraw1394 1.2.0.
> Upgrading to version 1.2.1 fixed this for me.

Thanks, this is valuable information. As far as I can see from the 
sources, 2.6.13...2.6.17 should work the same with respect to 
isochronous transmission. Maybe the cause of the reports was related to 
libraw1394 or there are driver problems with specific OHCI chips.
-- 
Stefan Richter
-=====-=-==- -=== ==--=
http://arcgraph.de/sr/



