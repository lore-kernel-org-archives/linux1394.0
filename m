Message-ID: <4BE9CBCF.3040905@s5r6.in-berlin.de>
Date: Tue, 11 May 2010 23:27:43 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: An API deficiency
References: <20100511161302.GB11700@redhat.com>
	<4BE99E10.9090203@s5r6.in-berlin.de>
	<20100511190400.GA17282@redhat.com>
In-Reply-To: <20100511190400.GA17282@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> I suppose we could also add a FW_CDEV_IOC_SEND_REPLY ioctl, which is
> like SEND_REQUEST, but goes to the node_id of the last incoming
> request we got.

That's prone to all kinds of races.  How about this:
  - add an ioctl that marks a handle from struct fw_cdev_event_request
    as "keep it around, want to send requests there later"
  - add an ioctl that is like FW_CDEV_IOC_SEND_REQUEST but takes
    aforementioned kind of handle as another argument,
  - add an ioctl that says "I'm done with that handle, forget it".

(Marginalia:  1. FW_CDEV_IOC_SEND_REPLY is a bad name for this REQUEST
ioctl.  An SBP-2 target would for example use it to read the initiator's
GUID and to send status blocks it.  2. What to do with the handle across
bus resets a.k.a. bus generation changes?  Invalidate it?  Would be
correct for FCP and SBP-2.)

Drawbacks:
  - It doesn't address the use case of an SBP-2 target that wants to
    double-check mgt_ORB.node_ID == sender_node_ID.  An obscure but
    valid use case.
  - It assumes that
        - if user A on node B is allowed to open char dev C /and/
        - if node D sends requests to node B to an address range that
          user A allocated via char dev C
    then user A is allowed to send requests to node D.

The latter sounds hard to explain, which is a bad sign.  The fact that
e.g. an AV/C controller runs on node C does not really have a direct
connection to what a random user on node D may do.  Something on node D
obviously wants to get cozy with node B.  Does the fact that this
happens via A's address range show that D has trust in whoever backs
that address range?  (Perhaps yes, but only perhaps.  Haven't thought it
through.)

We could also limit this FW_CDEV_IOC_SEND_REQUEST_to_handle alias
FW_CDEV_IOC_SEND_REPLY to the local node's char dev, following the
pattern that we alow openers of that char dev to modify the local node's
config ROM ( = install a target-type userspace driver on the local node).

If we don't want these hard-to-explain and possibly-wrong security
things, then we must have the FCP responder or SBP-2 target or whatever
use a regular open() on the respective char dev.

Moreover, there is another use case that shows that this "send a request
to a node from which I got a request lately" approach is not quite right:

Consider an SBP-2 target driver again.  If it is meant to implement
SBP-2 fully, it needs to support data buffers that are not located at
the initiator but at a third node.  That 3rd node is indicated by the
node ID part of command_block_ORB.data_descriptor.  So, an SBP-2 target
driver would have to implement the
  - look at all available juju FDs for one with a matching
    {card number, node ID, generation}
routine anyway.

So, the _general_ solution and the _easy to explain to somebody who
implements a security policy_ solution is to have such a client app to
go open the proper char dev.

> I'd prefer that my userspace app never have to know about the node_ids
> of the remote machines.  Node ids are a hardware layer detail that my
> application really shouldn't have to care about at all.

Your application has to care about the identity of nodes.  The identity
of a node is established by {card number, node ID, generation}.  Whether
this can be wrapped into something nicer is another question.  It can be
wrapped into an opaque handle in case of FCP (modulo security policy
considerations) but it ultimately cannot be anything else than
bare-metal {card number, node ID, generation} in case of SBP-2.
-- 
Stefan Richter
-=====-==-=- -=-= -=-==
http://arcgraph.de/sr/



