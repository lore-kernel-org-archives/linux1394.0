Subject: Re: Minimize the latancy of DVTS
From: Mark Knecht <markknecht@attbi.com>
In-Reply-To: <1046319887.1894.88.camel@kino.dennedy.org>
References: <OF1C36CDA2.E3D4C7BA-ONC1256CDA.00037666@guardianit.se>
	<20030226200739.B23153@morpheus> <1046310796.1781.9.camel@Godzilla>
	<20030226221244.A23412@morpheus>
	<1046317914.1894.57.camel@kino.dennedy.org>
	<20030226231219.A23542@morpheus> 
	<1046319887.1894.88.camel@kino.dennedy.org>
Message-Id: <1046322970.2626.56.camel@Godzilla>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 21:17:10 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Dan Maas <dmaas@maasdigital.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-02-26 at 20:24, Dan Dennedy wrote:

> It has been my intention that the libplug1394 stuff I started in
> libavc1394 really belongs in libiec61883. hmm.. your daemon suggestion 
> somewhat parallels the JACK audio server which manages application
> interconnections. libplug1394 provides some facility for hosting plugs
> too with librom1394 managing the configROM and libavc1394 facilitating
> targets.
> 

For accuracy, the Jack server doesn't manage connections, but simply
moves the audio between subscribed ports. The actual connections are not
really 'managed' at all today, but are just attached to Jack by the Jack
client adding itself to the graph.

It would be nice to have a real manager for this audio, and I think that
Bob Ham has written something called LADCCA (I hope that's right) that
can save and restore Jack connections. I was running 11 Jack
applications this evening at the same time with about 5mS latency and I
think at least 30 audio streams running between apps at the same time.
It was working wonderfully. However, it took me 15 minutes to patch all
the connections by hand! 




