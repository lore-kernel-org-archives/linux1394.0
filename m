Message-ID: <4713D576.40906@s5r6.in-berlin.de>
Date: Mon, 15 Oct 2007 23:02:46 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: don't let non-irm-capable nodes contend for
	bus-master.
References: <20071009223532.31229.26988.stgit@gandelf.nowhere.earth>
	<470C0A25.4060802@s5r6.in-berlin.de>
	<20071015185708.GF8543@nan92-1-81-57-214-146.fbx.proxad.net>
In-Reply-To: <20071015185708.GF8543@nan92-1-81-57-214-146.fbx.proxad.net>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Yann Dirson <ydirson@altern.org>
Cc: linux1394-devel@lists.sf.net

Yann Dirson wrote:
> On Wed, Oct 10, 2007 at 01:09:25AM +0200, Stefan Richter wrote:
>> Well, as far as current mainline Juju goes:  All cards always are IRMC
>> because fw-ohci and OHCI guarantee it.  If there is no IRMC found when
>> examining the topology, then that can only happen if the selfID buffer
>> contains corrupt data but nevertheless passed the existing sanity checks.
> 
> I'm not sure I understand your position well here.  Would you be
> willing to integrate such a patch when it would be ready, or do you
> consider it to be unnecessary for the mainline stack ?
> 
> I thought it would be nice to have this done right, and some people
> may have a use for simulating non-irm-capable nodes - but I'm mostly
> just speculating here, and I'd like to be sure if it's worth putting
> my efforts in that patch.

We typically don't add code which doesn't have in-tree users.  As long
as there is only an OHCI driver in mainline, or hypothetically spoken
only drivers for IRM capable chips like PCILynx, the firewire-core can
and probably should continue to assume that the local node can perform
bus management duties.

(The somewhat related disable-irm option of the old drivers only exists
because ieee1394's IRM implementation is incomplete and for a long time
had trouble interoperating with pre-1394a devices.  And there is still
bugzilla bug 8403.)

In case your firewire-vhci goes mainline and IRM-incapable VHCIs are
desired (e.g. if your use cases are limited to asynchronous traffic),
then such an off-switch for the bus manager code would of course go in.

That said, if card->irm_node dereferences can be guarded against NULL
pointer dereference in a light-weight manner (but cleaner than putting a
fake node in there), we can as well merge such guard and thus ease your
present out-of-tree development of firewire-vhci.
-- 
Stefan Richter
-=====-=-=== =-=- -====
http://arcgraph.de/sr/

