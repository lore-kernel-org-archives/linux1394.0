Message-Id: <200403311936.i2VJaevs015660@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: LaCie 200gb, Fedora Core 1 -- non-standard ROM format (0
 quads), cannot parse
In-Reply-To: <orekra9f1m.fsf@free.redhat.lsd.ic.unicamp.br>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 31 11:37:08 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: oliva@lsd.ic.unicamp.br
Cc: William.Ezell@microplexus.net, linux1394-devel@lists.sourceforge.net

On 30 Mar, Alexandre Oliva wrote:
> Have you by any chance already had a look here?
> http://www.ic.unicamp.br/~oliva/snapshots/FC1-firewire/

I had a quick look on the README you provide there. You seem to
address the scsi rescan issue. However the original poster cannot
access the drive because it is not even recognized at the CSR
level. Thus the sbp2 driver is not at all bound to the drive in
the first place. The scsi rescan issue on the other hand takes
place between the sbp2 driver and the scsi base driver and is
therefore unrelated to IEEE 1394 communication.
-- 
Stefan Richter
-=====-=-=-- --== =====
http://arcgraph.de/sr/




