Message-ID: <27dd34e60804241522hb359341l8f6ed5017a36d3c1@mail.gmail.com>
Date: Thu, 24 Apr 2008 15:22:59 -0700
From: "Dan Dennedy" <dan@dennedy.org>
Sender: ddennedy@gmail.com
Subject: Re: first shot at unified libraw1394
In-Reply-To: <48107634.3030203@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <27dd34e60804232356v34f6f708g93b3a959b43be245@mail.gmail.com>
	<48107634.3030203@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, Apr 24, 2008 at 4:59 AM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> Dan Dennedy wrote:
>  > and Kino crashes on exporting DV
>  > over Firewire. However, I am not sure at the moment if that is a new
>  > problem or was existing behaviour with the juju-specific libraw1394.
>
>  AFAIK iso transmission is so far almost entirely untested.  It will be
>  interesting to let this loose on all the various controllers.  Alas my
>  own camcorder is limited to DV-out.  Does Kino export also if no AV/C
>  device is attached?  Then I could test streaming between two PCs.

Yes, Kino will use AV/C as hint for which port to use, but it defaults
to port 0 if there is no AV/C device. Then, it broadcasts on channel
64. BTW, I successfully transmitted with test-dv on juju--at least I
think so--will have to run that test again.

Also, after sending this message, I tested ARM a little via the
libiec61883 test-plugs utility, which acts as a host for plug control
registers. It was not failing, but also seemed to be working
incorrectly like computation errors in the address mapping.

>  > maintainance slightly. OTOH, the lib is not actively being improved
>  > and this has little practical consequence.
>
>  A pro pos, which of the higher-level libraries are still "active", i.e.
>  supposed to be used in current applications?  libiec61883 of course...
>  What about librom1394, libavc1394?  It occurs to me that the design of

libavc1394 definitely is active. librom1394 is still used a lot just
to simply and easily lookup node capabilities--it works fine, so the
apps are not switching to something else simply because it has not
been necessary.

>  the new kernel ABI, being in parts at a higher level of abstraction than
>  raw1394's ABI, lends itself to more direct support of those libraries.
>  Similar to how libdc1394 is apparently able to make direct use of some
>  of the new concepts in firewire-core's ABI.

I have not been following it well enough to comment. I do not work
heavily on dvgrab or Kino anymore. I am slowly working on replacement
projects with less an emphasis on Firewire. Lately, I have been
thinking that dvgrab is too monolithic, but I have not made any
concrete plans.



