Message-ID: <47E92F78.4090509@s5r6.in-berlin.de>
Date: Tue, 25 Mar 2008 17:59:36 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: pointgrey dr2-hibw : "Error parsing configrom for node"
References: <20080325160354.GA15991@frolo.macqel>
In-Reply-To: <20080325160354.GA15991@frolo.macqel>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe De Muyter <phdm@localhost>
Cc: linux1394-devel@lists.sourceforge.net

Philippe De Muyter wrote:
> I have several Pointgrey cameras (and even a new one that I specially unpacked
> to check that) that make the kernel issue the following message :
> "Error parsing configrom for node" when plugged in a direct connexion
> to my linux boxes (2.6.22.17-0.1-bigsmp and 2.6.25-rc6).
> 
> Is that message really caused by an error, or is it a bad wording, or an
> error in the check code ?
> 
> The cameras seems to work correctly after that.

1.)  This can be a transient error or a terminal error.  Because of how
ieee1394 is implemented, it cannot foresee whether there will be further
read attempts in another bus generation or not.  Hence it logs the
message as soon as it occurs.

It is apparently only a transient error in your case, an these errors
are not uncommon.  Besides, the config ROM cache of ieee1394 is not
accessible by libraw1394 or libdc1394, hence a terminal ROM reading
error in ieee1394 may still not necessarily mean that raw1394 etc. would
be unable to access this node.  (Although it is likely that whatever
caused the terminal "Error parsing..." may also cause trouble for
raw1394 etc.).


2.)  This "Error parsing configrom for node..." actually means "Error
while fetching or parsing config ROM for node...".  Most often the
failure is already while trying to fetch the ROM, i.e. an I/O error.

The cause for the message being this unspecific and badly worded
ultimately boils down to laziness of the driver developers.  :-)

A number of devices don't provide correct CRCs in their ROM.  The driver
only warns about CRC errors but does not fail on them.

The "Error parsing..." could in theory also be caused by a bug in the
code which fetches and parses the ROM, but this is unlikely because this
code has been tested over the years with lots of devices and bus
configurations now.


1. + 2.)  One very common cause for transient I/O errors while fetching
the ROM is simply because the device has already set its "link active"
flag in the self ID packet but did not yet finish its initailization.
During this time the device answers any read request to its config ROM
header with 0 data or with ack_tardy.  Usually devices reset the bus
after they finished initialization and readied the config ROM.  (The
SBP-2 protocol has a clause that such a bus reset is not necessary under
some timing constraints.  Maybe other unit architecture specs have
similar rules.)  After the bus reset, ieee1394 restarts reading the
config ROM and should then succeed.  You get the "Error parsing..."
message during the phase in which the device is still initializing.

But as I said, there are many other possible causes for this error message.


BTW, the new firewire-core driver is different in three regards:  It
logs only terminal errors, not the uninteresting transient ones; if a
terminal error occurs, userspace clients don't have any chance to access
the node either; userspace clients like libdc1394 based ones may re-use
firewire-core's config ROM cache, hence don't cause redundant traffic
for config ROM reading.

The corresponding error message in firewire-core is unspecific as well
("giving up on config rom for node..."), but candidate code for Linux
2.6.26-rc1 allows to switch on very detailed diagnostics at runtime.
-- 
Stefan Richter
-=====-==--- --== ==--=
http://arcgraph.de/sr/



