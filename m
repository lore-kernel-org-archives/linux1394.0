Subject: Re: Root node
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <3F324473.13577.105C4B9@localhost>
References: <3F324473.13577.105C4B9@localhost>
Message-Id: <1060263536.8361.19.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug  7 06:40:10 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: michael.scholles@ipms.fraunhofer.de
Cc: linux1394 devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-08-07 at 06:22, Michael Scholles wrote:
> just theoretically speaking from the standard's point of view:
> 
> It MUST be the host controller (i.e. the PC) that ends up as root. For DCAM 

This is correct when only a host controller, dcam, and possibly a hub
are in a network. Otherwise, my DV camera is a good cycle master capable
root node.

> compliant cameras, there must be a Cycle Master (because isoch. traffic is 
> mandatory). Also, this must be the root of the network. Since DCAM cameras are 
> not allowed to be Cycle Master Capable (and hubs don't have a Link Layer that 
> can generate Cycle Start Packets), the PC has to be root.

True up until "the PC has to be root." Any cycle master capable node can
be root, but preferably an isochronous resource manager capable node is.





