Message-ID: <4BD0D6A3.3030302@s5r6.in-berlin.de>
Date: Fri, 23 Apr 2010 01:07:15 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Additional issues with libraw1394 & juju
References: <1271959569.3190.377.camel@thor>	
	<4BD0A277.9050707@s5r6.in-berlin.de>
	<1271972395.3190.741.camel@thor>
In-Reply-To: <1271972395.3190.741.camel@thor>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <phurley@charter.net>
Cc: linux1394-devel@lists.sourceforge.net

Peter Hurley wrote:
> Stefan Richter wrote:
>>> I'm not sure what the fix is here: should the flush
>>> timer reset happen *after* determining if a transaction label is
>>> available (in core-transaction.c/fw_send_request()) or should the label
>>> mask be cleared (in core-device.c/lookup_existing_device())?
>> Definitely not the latter.  Transaction layer and node management layer
>> are not at all connected like that.
> 
> My understanding of the overall juju architecture is limited. I assumed
> that transactions would be aborted for deleted nodes, and remote replies
> to dead nodes would be ignored.

tlabels:

Transaction labels are unique per tuples of sender node ID and responder
node ID.  Node IDs on the other hand are only meaningful within a single
bus generation, since node IDs may be shuffled between all nodes at each
bus reset.  Correspondingly, transactions cannot cross a bus reset.
Additionally, the lifetime of asynchronous transactions is limited by
the split transaction timeout.

nodes:

firewire-core has two FireWire node related classes:

  - struct fw_node is a class of low-level objects (low-level and
    core-internal) that are used to represent the bus topology within
    a single bus generation.

  - struct fw_device is a class of higher-level objects (exposed to
    kernel drivers and userspace drivers) that represent FireWire
    devices (= FireWire nodes) during the entire time during which
    they are present on the bus, i.e. across all bus resets.

So, the lifetime of an fw_device and the lifetime of a transaction are
not related.  It appears as if there was a connection between these
lifetimes in the special event that the FireWire node goes away from the
bus, which --- as a topology change --- is always accompanied by a bus
generation change.  Hence, coincidentally, all prior transactions'
lifetimes end at that moment too.  However, this is true for all
transactions and not only the ones that were directed to the node that
vanished at that point.

Furthermore, the lifetime of an fw_device instance necessarily extents
to possibly much longer than the actual presence of the corresponding
FireWire node on the bus.  The fw_device instance stays there for as
long as anyone holds a reference to it.

But also the lifetime of a transaction, and thus the usage of a tlabel,
can of course not be terminated instantaneously whenever a bus
generation update happens.  Instead, the transaction layer part of
fw-core terminates the transaction at the next convenient occasion.  In
order to prevent transactions which should already have been killed to
cause any effect anymore, we carefully track the number of the
generation in which the transaction is valid.  With some hardware
assistance, this makes sure that even though software cannot handle
events in real time, the transaction lifetime rules are not violated as
far as application-level software or other nodes on the bus can tell.

Anyway; long story short, there is no connection between transaction
labels and node representations.  The transaction layer part of
firewire-core just needs to observe bus generations and the age of
transactions, but is entirely oblivious of which nodes are there or
aren't.  Vice versa, the node management and everything above it is
oblivious of transaction labels and only indirectly concerned with
transaction lifetime management --- only in the way that it has to
qualify each destination node ID with the generation number in which
this ID is valid.

E.g., whether a request is valid or not does not depend on whether the
target node still exists or left the bus.  It only depends on whether
the bus generation which was specified for the request is still current.
(Even whether the destination node ID of the request actually exists in
this generation is immaterial to the validity of the request.  If there
is no node with that ID, there will simply be no ACK going to be
received after that request hit the bus.  The hardware will pass the
missing-ACK event up to software which then handles the transaction as
finished --- finished without success of course.)
-- 
Stefan Richter
-=====-==-=- -=-- =-===
http://arcgraph.de/sr/



