Message-ID: <4B27E6E6.103@s5r6.in-berlin.de>
Date: Tue, 15 Dec 2009 20:43:34 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 3/4] firewire: core: allow source filter for address
	handlers
References: <4B274305.905@ladisch.de> <4B27437F.4090700@ladisch.de>
In-Reply-To: <4B27437F.4090700@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> This patch adds a field to the fw_address_handler structure to allow
> drivers to register a handler for requests from a specific source node
> only.  This is useful for protocols like FCP where multiple devices with
> possibly multiple drivers must send requests to the same fixed address.

We have exactly four existing users of fw_core_add_address_handler:
  - firewire-sbp2
    This could use the per-device filter but doesn't really need to.
  - firewire-net
    Can't use the filter.
  - firedtv (its interface to firewire-core was merged by Linus now)
    Can't use the filter.
  - libraw1394
    Can't use the filter.
What's worse, libraw1394 will be broken by your RFC patch 4/4.  It
generally cannot rely on having a local node's device file available for
ioctls because of file permission/ ownership.

Generally, it does not look like firewire-core can be of great help to
application-layer drivers to verify incoming requests.  For example, an
FCP controller still needs to match subunits and FCP request--response
pairs.  But the real stumbling block is that all existing FCP
controllers, except for firedtv, are libraw1394 based. :-(
-- 
Stefan Richter
-=====-==--= ==-- -====
http://arcgraph.de/sr/



