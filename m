From: "Michael Scholles" <scholles@ipms.fraunhofer.de>
MIME-Version: 1.0
Subject: Re: 1394.1 support in ohci driver
Reply-to: michael.scholles@ipms.fraunhofer.de
Message-ID: <3E88116B.15925.82BF69@localhost>
In-reply-to: <F6E1228667B6D411BAAA00306E00F2A51619B5@pdc2.nestec.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar 30 23:58:16 2003
Content-type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: 7bit
Content-description: Mail message body
List-Id: <linux1394-devel.lists.sourceforge.net>
To: MINI MOL <mini@nestec.net>, "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

On 31 Mar 2003 at 12:54, MINI MOL wrote:
> Hi,
> 
> I need to configure the 1394 stack in a PC as a 1394 bridge.

Hello, 

> Specifically I want to know
> 
> 1. Can the current linux ohci driver be modified so that it will receive all
> the packets on the 1394 bus?

No, the OHCI spec forbids a snoop mode that is necessary for receiving ALL 
packets. Try old PCILynx cards if you really need that functionality.

But: 1394.1 does not need snooping. Physical IDs of 1394 are replaced by 
virtual IDs for addressing. If you try to send data across a bridge, then the 
packet is first send to the bridge with its physical ID, which translates the 
virtual ID into the physical ID required for the other bus. 1394.1 requires 
special Link Layer Controllers which are not available yet and also 1394.1 
compliant PHYs. Currently, only the new 1394b PHYs of TI support 1394.1.

Regards,
Michael Scholles
-- 
+---+---+-+-+-+-+ +---------------------------------------+
|   |   |_|_|_|_| | Michael Scholles / Fraunhofer IPMS    |
|___|___|_|_|_|_| | Division Director "Electronic Systems"|
|   |   |_|_|_|_| | Grenzstrasse 28; 01109 Dresden/Germany|
|___|___|_|_|_|_| | Phone: +49-(0)351-8823-201            |
|  __        __ | | Fax:   +49-(0)351-8823-266            |
| /_   /_   /_  | | michael.scholles@ipms.fraunhofer.de   |
|/    / /  /_/  | | http://www.ipms.fraunhofer.de         |
+-------+-------+ +---------------------------------------+




