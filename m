From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Minimize the latancy of DVTS
Message-ID: <20030226231219.A23542@morpheus>
References: <OF1C36CDA2.E3D4C7BA-ONC1256CDA.00037666@guardianit.se> <20030226200739.B23153@morpheus> <1046310796.1781.9.camel@Godzilla> <20030226221244.A23412@morpheus> <1046317914.1894.57.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1046317914.1894.57.camel@kino.dennedy.org>; from dan@dennedy.org on Wed, Feb 26, 2003 at 10:51:54PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 20:13:17 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Mark Knecht <markknecht@attbi.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

* Dan Dennedy (dan@dennedy.org) wrote:
> It's quite slick! I can have 2 analog converters on a single bus with
> independent clips playing to each, unplug one, and the other restarts
> (with interruption). Then, if I plug the converter back in, it restarts
> the second, and commences playback on the first unit from where it left
> off. With converters on independent ports/busses, of course there is no
> interruption.

That is really cool. Yes, eventually I do want to handle all of the
CMP/channel allocation stuff in user-space. This will involve the
libiec61883 library, and may require that we run a user-space daemon
in the background to act as a watchdog/arbiter of resources. (irmd?
iec61883d?)

Mark, is it really possible to transmit a DV stream during a bus reset
"seamlessly," with no dropped packets? If so, I'd definitely like to
support this, since it will help me out too.

Regards,
Dan



