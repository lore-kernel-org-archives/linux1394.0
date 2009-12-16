Message-ID: <4B289AE7.9080308@ladisch.de>
Date: Wed, 16 Dec 2009 09:31:35 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH 3/4] firewire: core: allow source filter for address
	handlers
References: <4B274305.905@ladisch.de> <4B27437F.4090700@ladisch.de>
	<4B27E6E6.103@s5r6.in-berlin.de>
In-Reply-To: <4B27E6E6.103@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Clemens Ladisch wrote:
> > This patch adds a field to the fw_address_handler structure to allow
> > drivers to register a handler for requests from a specific source node
> > only.  This is useful for protocols like FCP where multiple devices with
> > possibly multiple drivers must send requests to the same fixed address.
> 
> We have exactly four existing users of fw_core_add_address_handler:
>   - firewire-sbp2
>     This could use the per-device filter but doesn't really need to.
>   - firewire-net
>     Can't use the filter.
>   - firedtv (its interface to firewire-core was merged by Linus now)
>     Can't use the filter.
>   - libraw1394
>     Can't use the filter.

It will be needed for my new kernel audio driver (which isn't yet
anywhere near complete) to prevent conflicts with other drivers using
FCP.

> What's worse, libraw1394 will be broken by your RFC patch 4/4.

Okay, the existing cdev API is not to be changed.

However, there must be some solution to allow multiple applications/
drivers talk to to multiple devices via FCP.

>>>From what I've seen in FFADO, it allocates an address handler just
before sending an FCP request and drops it after receiving the response,
and hopes that nobody else wants to do FCP at the same time.  I don't
want to have to do this because it lacks any synchronization.

It looks as if the new firedtv code grabs the FCP response address for
the entire time the module is loaded.  This _will_ break all userspace
applications and any other FCP kernel driver.


I could change the patch so that both specific (one source node) and
generic address handlers can be registered for the same range, with the
specific handlers having priority.  This would mean that userspace
applications work like before, but do not see requests from a device for
which a kernel driver has registered a handler.
Would that be acceptable?


> Generally, it does not look like firewire-core can be of great help to
> application-layer drivers to verify incoming requests.  For example, an
> FCP controller still needs to match subunits and FCP request--response
> pairs.

This patch series doesn't try to address this; these are obviously
device- and driver-specific concers.  The point is to add the minimal
filtering required to allow multiple drivers like firedtv and audio to
coexist.


Best regards,
Clemens



