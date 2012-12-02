Date: Sun, 2 Dec 2012 13:53:55 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 2/3] staging/fwserial: Limit tx/rx to 1394-2008 spec
	maximum
Message-ID: <20121202135355.63ca7192@stein>
In-Reply-To: <1354378232.2531.65.camel@thor>
References: <1354132284-3268-1-git-send-email-peter@hurleysoftware.com>
	<1354132284-3268-3-git-send-email-peter@hurleysoftware.com>
	<20121201152742.5a75dc71@stein> <1354378232.2531.65.camel@thor>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

(dropped Cc: Greg, some uninteresting 1394 arcana following)

On Dec 01 Peter Hurley wrote:
> On Sat, 2012-12-01 at 15:27 +0100, Stefan Richter wrote:
> > On Nov 28 Peter Hurley wrote:
> ....
> > > --- a/drivers/staging/fwserial/fwserial.c
> > > +++ b/drivers/staging/fwserial/fwserial.c
> > > @@ -179,7 +179,7 @@ static void dump_profile(struct seq_file *m, struct stats *stats)
> > >  /* Returns the max receive packet size for the given card */
> > >  static inline int device_max_receive(struct fw_device *fw_device)
> > >  {
> > > -	return 1 <<  (clamp_t(int, fw_device->max_rec, 8U, 13U) + 1);
> > > +	return 1 <<  (clamp_t(int, fw_device->max_rec, 8U, 11U) + 1);
> > >  }
> > 
> > The change is OK, but the overall function is debatable.
> >   - The term 'card' in the comment is IMO confusing.  In the firewire
> >     subsystem, 'card' is the parent device of a local node's fw_device.
> 
> Fair enough (although there is a 1:1 correspondence, if not
> equivalence).

Correcting myself:  Within drivers/firewire/, the term 'card' is used for
struct fw_card instances, which represent the local bridge device between
1394 bus and local bus.  Of course any struct fw_device instance is a
child of a struct fw_card instance, regardless whether it stands for a
local node or a remote node.

I.e. typeof(card) == struct fw_card* != struct fw_device* is what I am
personally used to and is the reason for my irritation. :-)

[outbound block packet payload]
> To my mind, all the more reason for canonical implementations of these
> functions in firewire.h (with the reasoning and commentary ;).

I had a look at the other drivers.
core-cdev.c::init_request:  disregards bus_info_block.max_rec
core-cdev.c::ioctl_send_response:  doesn't care at all
firewire-net:  needs it in a similar way as fwserial does, but
  - needs to look it up both from struct fw_device and from ARP packets
  - may rely on max_rec >= 8 as per RFC 2374
  - subtracts an RFC 2374 specific overhead
firewire-sbp2:  needs it in a somewhat similar way as fwserial does, but
  - needs the local max_rec, not the remote max_rec
  - stores it as log2(size) - 2, not as absolute size
sbp-target:  gets told by the initiator what request size is possible
sound/firewire and drivers/media/firewire:  don't care, they take it for
granted that they get their moderately sized control packets across, and
they couldn't compensate for lower limits anyway

firewire-sbp2 does it all in a single C statement.  firewire-net does it
in three statements and needs it at two places, which is reason enough for
firewire-net not to define it as an inline function.

Since it turns out that you can drop the limit_bw parameter, you could do
it similarly simple as in firewire-sbp2:

static int fwserial_create(struct fw_unit *unit)
[...]
		port->max_payload = 512;

(Is this really needed?  Can this ever be touched before the subsequent
call to fwserial_add_peer?  If yes, is 512 safe in the first place?)

static void fwserial_release_port(struct fwtty_port *port)
[...]
	port->max_payload = 512;

(Is this really needed?)

static void fwserial_virt_plug_complete(struct fwtty_peer *peer,
[...]
	port->max_payload = min(peer->max_payload, peer->fifo_len);

static int fwserial_add_peer(struct fw_serial *serial, struct fw_unit *unit)
[...]
	peer->max_payload = 2 << min3(/* IEEE 1394-2008 table 8-8 */
				      parent->max_rec,
				      /* IEEE 1394-2008 tables 6-4, 16-18 */
				      parent->max_speed + 8, 11U);

A variation of the min3(...) could be shared between firewire-net,
firewire-sbp2, and fwserial, but I don't see a great benefit from it.
If it had already existed in firewire.h and been used in the SBP-2
driver or/and the RFC 2743 driver, it still would not have been obvious
whether it would be appropriate for a TTY protocol driver.
-- 
Stefan Richter
-=====-===-- ==-- ---=-
http://arcgraph.de/sr/



