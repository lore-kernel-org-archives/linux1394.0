Message-Id: <200404040943.i349hWQc009941@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] enable cycle master
In-Reply-To: <20040403084427.GA10606@codepoet.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr  4 01:45:00 2004
Content-Type: TEXT/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: andersen@codepoet.org
Cc: linux1394-devel@lists.sourceforge.net

On  3 Apr, Erik Andersen wrote:
> The closest I can find for free (I'm too cheap to pay IEEE) is a
> draft of 1394b:

It is only an amendment/ supplement and deals almost exclusively
with hardware changes relative to IEEE 1394 and 1394a. The 1394a
supplement also changes several points relevant to software and
corrects numerous 'bugs' of IEEE 1394. When reading sections in
IEEE 1394, one must always look up the same section in IEEE 1394a
to avoid being trapped by the errors in IEEE 1394.

(Moreover, IEEE 1394 cannot be read without good secondary
literature because the spec was written in a horribly
inaccessible manner. The table of contents is only 2 hierarchies
deep and there is no index. That is, you have a hard time
searching in the spec and may miss important cross references.
The 1394 working group should have taken one week more time of
editing and maybe charge $5 more for each copy of the spec simply
for having a proper TOC and index. The Firewire architecture
could be working much better right now if they did. I never saw
such a badly readable spec that costs so much money; maybe it's
because I'm not an electrical or software engineer. End of rant.)

root node:
- the node with the highest physical ID
- the only node that is parent node of all others, i.e. is not
  child node of another
- because child nodes signal bus arbitration requests to their
  parent node, the root node takes extra responsibility in bus
  arbitration

cycle master:
- isochronous traffic occurs in regular intervals of 125=B5s
- the cycle master signals the beginning of each interval to the
  other nodes by emitting cycle start packets
- only the root node may be cycle master
- not all FireWire devices are cycle master capable, e.g. all
  SBP2 devices I possess and a 6port hub I have here are not CMC

bus manager:
- a node that fulfills several more or less complex managing
  functions, such as "publishing" a topology map, optimize the
  gap count, power management, and more
- BMCapable nodes contend for BM role by trying to get their ID
  into a certain register at the IRM first

isochronous resorce manager:
- provides for central allocation of isochronous bandwith and
  isochronous channels
- if no bus manager is present, must fulfil certain BM functions
  (a) and may fulfil certain other BM functions
- (a) includes: check that the root node is CMC, otherwise select
  a new root and reset the bus; if the root is CMC, set the
  force_root flag of the root node so that it stays root after a
  bus reset, then switch on its CM function by setting a certain
  bit in one of root's CSR

Cycle master and IRM are necessary for isochronous traffic. They
are not necessary for asynchronous traffic such as SBP2 protocol,
self identification, or PHY configuration. The bus manager is
purely optional.

IEEE 1394 clause 8.3.2.2.1 describes some aspects of how the CM
is enabled. IEEE 1394a clause 8.3.2.2.1 corrects some very wrong
provisions of IEEE 1394.

IEEE 1394 clause 8.4.2.6 describes the determination,
stabilization, and activation of the CM. IEEE 1394a clause
8.4.2.6 provides some background information and adds a clause
8.4.2.6A that introduces a capability-based scheme for the root
node selection by the BM or IRM.

IEEE 1394 clause 8.5.2 describes states and state transitions of
nodes that contend for and possibly become IRM. One of the states
describes how the IRM queries the BM, and one of the transitions
describes when to do this query. Neither is currently implemented
in Linux. Instead, there is a misleading and completely "dead" BM
id variable implemented.

If you want to play around with root node selection, do the
following:
- install libraw 0.10.0 or later
- install Manfred Weihs' 1394commander
- run gscanbus for watching the bus topology; the uppermost node
  is the root node
- You can select another root by (i) setting the force_root flag
  of the node of your choice and (ii) reset the bus. This can be
  done by the following commands in 1394commander:
  (i) p 0x##800000
  where ## is the hexadecimal physical ID of the node to become
  the new root node after bus reset, which is triggered by
  (ii) br

This is what the nodemgr code of the ieee1394 driver is doing
when it detects that that the root node is not CMCapable. It sets
the force_root flag of its own node (the host bus adapter card),
because it assumes that the card can be cycle master, and then
resets the bus.

The nodemgr also sets the force_root flag of the current root if
this node is CMC but does not reset the bus then of course.

Your own patch disabled both functions. By doing them manually,
you might perhaps be able to find out which of them breaks SBP2
logins of your hardware configuration.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-- -=3D-- --=3D--
http://arcgraph.de/sr/




