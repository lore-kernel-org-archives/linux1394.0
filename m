Message-Id: <200407270041.i6R0fTZ4020970@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: generic bandwidth restriction?
In-Reply-To: <1447.1090824419@www40.gmx.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul 26 17:44:28 2004
Content-Type: TEXT/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: martinvseverdingen@gmx.net
Cc: linux1394-devel@lists.sourceforge.net

On 26 Jul, martinvseverdingen@gmx.net wrote:
> I realized a bandwidth restriction of 32 MByte/s for one OHCI board. I kn=
ow
> this is true for isochronous transfers but not for Asynchronous. Is there
> any chance to avoid this or does anyone has a pointer to the source file
> where the restriction takes place?

There is no such restriction anywhere, at least not to my
knowledge. I suspect you just encounter the effects of several
factors that reduce effective bandwith.

If there is only one node A writing asynchronously to node B
using data block requests, then the following happens on the bus
(not taking any 1394a or 1394b shortcuts into account)
- A wins async arbitration and sends a write data block request
  packet, consisting of 6 quadlets overhead and payload
- maximum payload size is 2048 bytes for async S400 transactions,
  applications should utilize this maximum for best throughput
- 0.04...0.05=B5s pause
- B sends an ack packet of 1 byte length
- subaction gap occurs, takes about (28+gap_count*16)/base_rate
  (gap_count: PHY tunable, standard is 63, base_rate: ~98.3MHz)
- B sends write response packet of 4 quadlets to A
- 0.04...0.05=B5s pause
- A sends 1 byte ack
- arbitration reset gap occurs which takes about (52+gap_count*
  32)/base_rate
And repeat. The effective bandwith is how much payload you can
get over the bus per second, with all gaps and packet overhead
around it. Further reductions may be introduced by overhead of
high level protocols (consuming some of the payload for their
headers) or by hardware/software limitations at the application
layer.

Just for thoroughness: If node B does not respond immediately on
every write request, more arbitration reset gaps are occurring
during transmission of the same amount of data. On the other
hand, if node B is fast enough to respond immediately after
reception of a write request, it may also concatenate its write
response to its ack packet, thus eliminating a subaction gap. Or
the response might even be given by the ack byte, thus
eliminating both the subaction gap and the response packet.

The difference between arbitration reset gap and subaction gap is
that the former signals the start of a new round of fair
arbitration. A node may send only one async packet per fairness
interval.

Note that there are of course some more types of asynchronous
transactions than the block write described above. Block writes
are for example used if data from a SBP2 disk ar read. (The disk
writes to the PC.)

Aside from the traffic explained above, the cycle master (if
there is one) broadcasts a cycle start packet about every 125=B5s.
This takes 5 quadlets and another subaction gap. Asynchronous
traffic may hinder the cycle master to broadcast exactly every
125=B5s, however the average of isoch cycle lengths will still be
125=B5s. Isochronous packets are allowed a maximum payload of 4096
bytes (at S400), thus the 32 MB/s you mentioned as isoch bandwith
limit.

The gap_count mentioned above is a variable maintained
(hopefully) consistently in the PHYs of all nodes. The gap_count
is always falling back to the default maximum of 63 when at least
two bus resets occurred subsequently. The bus master node or
isoch resource master node may reduce this value. You can measure
yourself how a reduced gap_count increases asynchronous
throughput, if there is no bus manager and your Linux PC is isoch
resource manager. Get Manfred Weihs' 1394commander and run this
command:  echo p 0x00450000 | 1394commander
This quadlet is valid for a bus consisting of only two nodes. If
there are three nodes, replace the 5 by 7. Higher values are
required the longer the distance between the two topologically
furthest nodes is or if there are slow repeating PHYs in between.=20
Before and after you run the command, measure throughput with the
asynchronous application of your choice, e.g. by using hdparm on
an SBP2 harddisk.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-- -=3D=3D=3D =3D=3D-=3D=3D
http://arcgraph.de/sr/




