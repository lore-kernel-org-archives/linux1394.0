Message-ID: <4B28A2F7.6010700@s5r6.in-berlin.de>
Date: Wed, 16 Dec 2009 10:05:59 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 3/4] firewire: core: allow source filter for address
	handlers
References: <4B274305.905@ladisch.de> <4B27437F.4090700@ladisch.de>
	<4B27E6E6.103@s5r6.in-berlin.de> <4B289AE7.9080308@ladisch.de>
In-Reply-To: <4B289AE7.9080308@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> However, there must be some solution to allow multiple applications/
> drivers talk to to multiple devices via FCP.

Exactly.  It only isn't there because it nobody implemented it.

> From what I've seen in FFADO, it allocates an address handler just
> before sending an FCP request and drops it after receiving the response,
> and hopes that nobody else wants to do FCP at the same time.  I don't
> want to have to do this because it lacks any synchronization.

My guess is that gscanbus does it similarly since several gscanbus
instances can work at a time.  But that's just luck and not how it is
supposed to be.

> It looks as if the new firedtv code grabs the FCP response address for
> the entire time the module is loaded.  This _will_ break all userspace
> applications and any other FCP kernel driver.

Correct.  As long as firedtv is loaded into the kernel, no other program
can use FCP.  (On the new stack.)

> I could change the patch so that both specific (one source node) and
> generic address handlers can be registered for the same range, with the
> specific handlers having priority.  This would mean that userspace
> applications work like before, but do not see requests from a device for
> which a kernel driver has registered a handler.
> Would that be acceptable?

No, because it does not solve the problem.

firewire-core has to do it similarly like ieee1394:  Register an own
handler for FCP_REQUEST and FCP_RESPONSE, and have one or three driver
handler lists for FCP handlers.  Then multiplex from the core handler to
each registered driver FCP handler.

It may be possible to implement this transparently behind the current
fw_core_add_address_handler API.  Or we may need to introduce a new
in-kernel API to register and unregister FCP handlers, but if at all
possible, the corresponding firewire-cdev interface to userspace should
stay unchanged.  (I.e. we should avoid having to extend the userspace
ABI and libraw1394 for FCP over juju.)  And if the firewire-cdev
interface can stay unchanged, chances are that the in-kernel interface
can stay unchanged too.

Regarding a kernel audio driver:

Device control (and hence device discovery) needs to stay in userspace
because there are simply too many different device types.  So, the audio
streaming kernel component in which the FFADO folks are interested in
might end up not having to deal with FCP at all.

Ditto a possible DV/HDV V4L2 bridge driver:  To me, V4L2 does not look
like it offers tape transport control, hence such a driver (if anybody
writes it) might not deal with FCP either.
-- 
Stefan Richter
-=====-==--= ==-- =----
http://arcgraph.de/sr/



