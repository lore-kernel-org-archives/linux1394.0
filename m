Subject: Re: Minimize the latancy of DVTS
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030226231219.A23542@morpheus>
References: <OF1C36CDA2.E3D4C7BA-ONC1256CDA.00037666@guardianit.se>
	 <20030226200739.B23153@morpheus> <1046310796.1781.9.camel@Godzilla>
	 <20030226221244.A23412@morpheus>
	 <1046317914.1894.57.camel@kino.dennedy.org>
	 <20030226231219.A23542@morpheus>
Message-Id: <1046319887.1894.88.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 20:38:15 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Mark Knecht <markknecht@attbi.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-02-26 at 23:12, Dan Maas wrote:
> * Dan Dennedy (dan@dennedy.org) wrote:
> > It's quite slick! I can have 2 analog converters on a single bus with
> > independent clips playing to each, unplug one, and the other restarts
> > (with interruption). Then, if I plug the converter back in, it restarts
> > the second, and commences playback on the first unit from where it left
> > off. With converters on independent ports/busses, of course there is no
> > interruption.
> 
> That is really cool. Yes, eventually I do want to handle all of the
> CMP/channel allocation stuff in user-space. This will involve the
> libiec61883 library, and may require that we run a user-space daemon
> in the background to act as a watchdog/arbiter of resources. (irmd?
> iec61883d?)

It has been my intention that the libplug1394 stuff I started in
libavc1394 really belongs in libiec61883. hmm.. your daemon suggestion 
somewhat parallels the JACK audio server which manages application
interconnections. libplug1394 provides some facility for hosting plugs
too with librom1394 managing the configROM and libavc1394 facilitating
targets.

Really, all of this needs to be wrapped up into a daemon or collection
of daemons for applications to use. CMP defines master plugs that denote
the number of individual plugs, where plugs could belong to one or more
apps. Likewise, AV/C defines a single unit with multiple subunits. AV/C
also specifies a patch-bay-like protocol for managing interconnects
between 1394 plugs and other "external" plugs--like connect S-Video to
1394 plug 0. This could be interesting when used in conjunction with
V4L2 and ALSA.








