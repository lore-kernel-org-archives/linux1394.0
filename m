Subject: Re: MacAlly external HD enclosure not working
References: <A86D3DD2-F60E-11D8-86CE-00039303BE58@s5r6.in-berlin.de>
From: Ian Soboroff <ian.soboroff@nist.gov>
In-Reply-To: <A86D3DD2-F60E-11D8-86CE-00039303BE58@s5r6.in-berlin.de> (Stefan
 Richter's message of "Tue, 24 Aug 2004 22:46:22 +0200")
Message-ID: <9cfy8k4jkw9.fsf@rogue.ncsl.nist.gov>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Aug 24 14:18:35 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter <stefanr@s5r6.in-berlin.de> writes:

> Some combo enclosures have a goofy connection detection that is
> triggered by bus power on the FireWire port. Most PC notebooks
> do not provide bus power for FireWire, so the enclosure's chip
> does not become aware of the host attached to its FireWire port.
> Nothing can be done in such a case (except for adding bus power
> by a 3rd device); however there may be another cause.

Shrug.  This enclosure has an external power brick, and the laptop's
Firewire port isn't powered (it's the little style plug).  I suppose
this could be the case.  So I plugged the enclosure into a Dell
workstation with a Firewire jack, and got the same response (running
RHEL3, kernel 2.4.21-15.0.2).

> Could you also run the gscanbus utility? It requires the /dev/raw1394
> device file and the raw1394 kernel driver. Gscanbus should show the
> host and the external device as icons. If you click on the device,
> the so-called selfID information and some config ROM contents are
> shown. Please post that, if available.


SelfID Info
-----------
Physical ID: 0
Link active: Yes
Gap Count: 63
PHY Speed: S400
PHY Delay: <=144ns
IRM Capable: No
Power Class: None
Port 0: Not connected
Port 1: Connected to parent node
Init. reset: Yes

CSR ROM Info
------------
GUID: 0x0000000000000000
Node Capabilities: 0x00000000
Vendor ID: 0x00000000
Unit Spec ID: 0x00000000
Unit SW Version: 0x00000000
Model ID: 0x00000000
Nr. Textual Leafes: 0

Vendor: (null)
Textual Leafes: 

AV/C Subunits
-------------
N/A




