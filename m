From: "Michael Scholles" <scholles@ipms.fraunhofer.de>
MIME-Version: 1.0
Subject: Re: Root node
Reply-to: michael.scholles@ipms.fraunhofer.de
Message-ID: <3F3274AA.17476.1C21182@localhost>
In-reply-to: <1060263536.8361.19.camel@dan>
References: <3F324473.13577.105C4B9@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug  7 06:46:04 2003
Content-type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: 7bit
Content-description: Mail message body
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 devel <linux1394-devel@lists.sourceforge.net>

On 7 Aug 2003 at 9:38, Dan Dennedy wrote:
> On Thu, 2003-08-07 at 06:22, Michael Scholles wrote:
> > just theoretically speaking from the standard's point of view:
> > 
> > It MUST be the host controller (i.e. the PC) that ends up as root. For DCAM 
> 
> This is correct when only a host controller, dcam, and possibly a hub
> are in a network. Otherwise, my DV camera is a good cycle master capable
> root node.
> 
> > compliant cameras, there must be a Cycle Master (because isoch. traffic is
> > mandatory). Also, this must be the root of the network. Since DCAM cameras are
> > not allowed to be Cycle Master Capable (and hubs don't have a Link Layer that
> > can generate Cycle Start Packets), the PC has to be root.
> 
> True up until "the PC has to be root." Any cycle master capable node can
> be root, but preferably an isochronous resource manager capable node is.
> 

I completely agree. In my previous mail, I was just thinking of a network 
consisting of a PC connected to one or more DCAM cameras maybe via hubs.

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




