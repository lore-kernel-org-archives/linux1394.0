Subject: Additional issues with libraw1394 & juju
From: Peter Hurley <phurley@charter.net>
Date: Thu, 22 Apr 2010 14:06:09 -0400
Message-ID: <1271959569.3190.377.camel@thor>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

In addition to the patch just sent, there's several other issues I've
discovered outstanding with libraw1394 & juju.

First:  In libraw1394/src/fw.c/handle_inotify(), I suspect that multiple
inotify_events are sometimes being read with only the first event being
processed. I think this may occur when the kernel driver removes all
the /dev nodes and re-creates them. This looks trivial to resolve.

Second: It's relatively easy to saturate the 64 transaction labels
available when doing quadlet reads even on an S400 bus. I have yet to
saturate the 'old' drivers.  I'd propose at least 4x that number.

Third:	When the kernel driver "rediscovers" a device (see trace log
below), it doesn't reset the transaction label mask. Unfortunately, a
user-mode client has no way of knowing this sequence has taken place.
So, for example, if the client continues to re-transact after an
RCODE_SEND_ERROR, the flush timer will continually get pushed up which
stalemates the client (no transaction will ever be possible until the
client gives up). I'm not sure what the fix is here: should the flush
timer reset happen *after* determining if a transaction label is
available (in core-transaction.c/fw_send_request()) or should the label
mask be cleared (in core-device.c/lookup_existing_device())?

------ Item #3 trace log ------
<< unplugged cable >>
firewire_ohci: 1 selfIDs, generation 69, local node ID ffc0
firewire_ohci: selfID 0: 807f8852, phy 0 [--.] S400 gc=63 +0W Lci

<< replugged cable >>
firewire_ohci: 2 selfIDs, generation 71, local node ID ffc0
firewire_ohci: selfID 0: 807f8890, phy 0 [p-.] S400 gc=63 +0W Lc
firewire_ohci: selfID 0: 817f8cd6, phy 1 [c--] S400 gc=63 -3W Lci
firewire_core: skipped bus generations, destroying all nodes
firewire_ohci: 2 selfIDs, generation 72, local node ID ffc0
firewire_ohci: selfID 0: 80458890, phy 0 [p-.] S400 gc=5 +0W Lc
firewire_ohci: selfID 0: 81458cd6, phy 1 [c--] S400 gc=5 -3W Lci
firewire_core: rediscovered device fw0
firewire_core: created device fw1: GUID 00053d00807ac5b4, S400

Fourth and last: I suspect that it's possible for a user-mode client to
force the driver to permanently dump the local node. If a client is
saturating the driver with quadlet reads and a bus reset occurs, the
driver may be unable to read the config rom header (since it uses the
transaction layer to do so). After 5 retries, it will dump the local
node. I've observed this but didn't realize the significance at the
time. When I have a moment, I'll try to reproduce this.

Regards,

Peter Hurley




