From: "Matt Pujol" <mattp@lsil.com>
Subject: RE: PATCH: Enhanced IRM capabilities
Message-Id: <LCEIIHMNDMMNBIKJGOEKAEDADFAA.mattp@lsil.com>
MIME-Version: 1.0
In-Reply-To: <1037739463.5309.282.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 19 16:50:01 2002
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>
Cc: Ben Collins <bcollins@debian.org>

Hi Steve,

A suggestion for a more complete 1394a solution would be make sure the local
node is closer to the natural root of the bus before issuing a bus reset.
Rather than just considering the current root, take a look at the other
IRM-capable nodes on the bus.  It's very possible that an equally
appropriate node closer to the natural root than the local node.

Regards,

Matt

/***********************
Matt Pujol
CoreWare Product Marketing
USB and 1394 CoreWare Technologies
Consumer Custom Solutions Division

LSI Logic
2001 Danfield Court
Fort Collins, Co 80525
970-206-5816
970-206-5116 fax
matt.pujol@lsil.com
***********************/

-----Original Message-----
From: linux1394-devel-admin@lists.sourceforge.net
[mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Steve
Kinneberg
Sent: Tuesday, November 19, 2002 1:58 PM
To: Linux1394dev
Cc: Ben Collins
Subject: PATCH: Enhanced IRM capabilities


This patch adds some of the functionality that a 1394a-2000 Enhanced IRM
node must do.  Specifically, it checks if the current IRM has the same
capabilities as the local node, and will issue a bus reset with the
force root flag set so that the local node will become the root node and
thus the IRM.  This behavior is specified in 8.4.2.3 of 1394a-2000.
Also, if the local node is the IRM, it sets the valid bit in the
broadcast_channel register and performs a broadcast write to all other
nodes.

This patch does require the CSR patch that Ben has already applied to
the trunk.

This patch gets the Linux 1394 stack closer to being a true IRM with
respect to IEEE 1394a-2000.  Another item needed for true IRM capability
is setting the generation field in the bus_info_block to non-zero.  I do
not currently know if this is done properly in the stack yet.  Dealing
with the generation field in a compliant manner looks as though it might
be a bit hairy.

--
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




