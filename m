From: "Michael Scholles" <scholles@ipms.fraunhofer.de>
MIME-Version: 1.0
Subject: Re: Root node
Reply-to: michael.scholles@ipms.fraunhofer.de
Message-ID: <3F324473.13577.105C4B9@localhost>
In-reply-to: <20030807094552.GA17715@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug  7 03:20:03 2003
Content-type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: 7bit
Content-description: Mail message body
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 devel <linux1394-devel@lists.sourceforge.net>

On 7 Aug 2003 at 11:45, Arne Caspari wrote:
> Hello!
> 
> I know there was some discussion about how the root node on the bus is
> determined. I spent some time trying different (DCAM) cameras with linux and
> always get the problem that the camera or a dump firewire hub are going to be
> the root node. 
> 
> I remember that some time ago, there was a parameter "attempt_root" for the
> ohci1394 module, but it seems to be disappeared. 
> 
> Is there a way to tweak ohci1394 to get a better handling of the root node? 
> 
Hello,

just theoretically speaking from the standard's point of view:

It MUST be the host controller (i.e. the PC) that ends up as root. For DCAM 
compliant cameras, there must be a Cycle Master (because isoch. traffic is 
mandatory). Also, this must be the root of the network. Since DCAM cameras are 
not allowed to be Cycle Master Capable (and hubs don't have a Link Layer that 
can generate Cycle Start Packets), the PC has to be root.

So something is missing in the Linux stack. But I don't know to what extent and 
how to solve the problem, because I'm not familiar with the Linux source code.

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




