Subject: Re: MacAlly external HD enclosure not working
Mime-Version: 1.0 (Apple Message framework v553)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
In-Reply-To: <9cfy8k4jkw9.fsf@rogue.ncsl.nist.gov>
Message-Id: <4D3D01EC-F625-11D8-95B1-00039303BE58@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Aug 24 16:28:34 2004
Content-Type: text/plain; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ian Soboroff <ian.soboroff@nist.gov>
Cc: linux1394-devel@lists.sourceforge.net

On 24 Aug, Ian Soboroff wrote:
>> Some combo enclosures have a goofy connection detection that is
>> triggered by bus power on the FireWire port.
[...]
> Shrug.  This enclosure has an external power brick, and the laptop's
> Firewire port isn't powered (it's the little style plug).  I suppose
> this could be the case.  So I plugged the enclosure into a Dell
> workstation with a Firewire jack, and got the same response (running
> RHEL3, kernel 2.4.21-15.0.2).

OK, then this kind of connection detection is not the case here.

> SelfID Info
> -----------
> Physical ID: 0
> Link active: Yes
> Gap Count: 63
> PHY Speed: S400
> PHY Delay: <=144ns
> IRM Capable: No
> Power Class: None
> Port 0: Not connected
> Port 1: Connected to parent node

This is all as it should be. Especially the link is active.

> Init. reset: Yes

What's more, the enclosure is actually the node who initiated
the last bus reset. The one occasion when SBP-2 devices trigger
a reset (what I know of) is when their drive and link became
ready and a config ROM was generated for host nodes to read.

> CSR ROM Info
> ------------
> GUID: 0x0000000000000000
> Node Capabilities: 0x00000000
> Vendor ID: 0x00000000
> Unit Spec ID: 0x00000000
> Unit SW Version: 0x00000000
> Model ID: 0x00000000
> Nr. Textual Leafes: 0
>
> Vendor: (null)
> Textual Leafes:

Alas, both gscanbus and the ieee1394 driver's nodemgr did
not succeed to read the ROM. (According to the log in your
previous mail, the nodemgr attempted to read it indeed but
failed with an unspecific message about a parse error.) The
nodemgr needs the ROM to decide which protocol driver to
bind to a unit, e.g. sbp2 if unit spec id = 0x609e and unit
sw version = 0x10483.

If I understand correctly how gscanbus works, it has an own
little routine to fetch and interpret the ROM. This indicates
that the HD enclosure really did not construct a (valid)
config ROM.

Something like this happens e.g. if an IDE disk is jumpered
as slave but the bridge expects it to be master. However I
find this not very likely since the USB bridge in your
enclosure works. But at least if you assembled the drive
yourself, check how the jumper is set.
-- 
Stefan Richter
http://arcgraph.de/sr/




