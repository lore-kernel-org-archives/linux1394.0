From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Minimize the latancy of DVTS
Message-ID: <20030227142808.B25222@morpheus>
References: <OF1C36CDA2.E3D4C7BA-ONC1256CDA.00037666@guardianit.se> <20030226200739.B23153@morpheus> <1046310796.1781.9.camel@Godzilla> <20030226221244.A23412@morpheus> <1046317914.1894.57.camel@kino.dennedy.org> <20030226231219.A23542@morpheus> <1046319887.1894.88.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1046319887.1894.88.camel@kino.dennedy.org>; from dan@dennedy.org on Wed, Feb 26, 2003 at 11:24:47PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 27 11:29:11 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Mark Knecht <markknecht@attbi.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

* Dan Dennedy (dan@dennedy.org) wrote:
> Really, all of this needs to be wrapped up into a daemon or collection
> of daemons for applications to use. CMP defines master plugs that denote
> the number of individual plugs, where plugs could belong to one or more
> apps.

Yes, after more thinking on this, I'm almost sure there needs to be a
daemon. The clincher is what happens if a plug-using application
crashes - we don't want the old ports lying around, they need to be
cleaned up. This would be easy if the port management was done by a
daemon, which clients could talk to with a simple IPC protocol over
UNIX domain sockets. If an application crashes, the socket would close
and the daemon could then take care of the clean-up.

We should also think about dynamic additions to the ConfigROM -
e.g. if we're receiving DV or MPEG we should indicate that capability
in the ConfigROM directory.

I am hoping that this daemon could be started automatically by the
first 61883-aware application, and stopped by the last one, so that it
wouldn't need to be integrated with /etc/rc startup scripts.

Regards,
Dan



