From: "Michael Scholles" <scholles@ipms.fraunhofer.de>
MIME-Version: 1.0
Subject: Re: Firewire Over Ethernet
Reply-to: michael.scholles@ipms.fraunhofer.de
Message-ID: <3F045C1A.4065.30CF27@localhost>
In-reply-to: <Pine.LNX.4.53.0307031017120.1391@nemesis.cs.yorku.ca>
References: <20030703125243.GW501@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul  3 07:40:01 2003
Content-type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: 7bit
Content-description: Mail message body
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Hogue <hogue@cs.yorku.ca>
Cc: linux1394-devel@lists.sourceforge.net

On 3 Jul 2003 at 10:23, Andrew Hogue wrote:

> Hi,
> 
> The NEC product that supports firewire over CAT-5 is cool but there's one
> drawback.  It says on the product sheet that the max speed is only
> 100Mbps.  This isn't very much considering one of the reasons for using
> Firewire is that it has a speed of 400Mbps right?
> 
> I've seen a chip from Texas instruments (TSB17BA1) which is a 1394b-2002
> compliant cat5 cable transceiver as well but the max speed is 100Mbps once
> again.
> 
> Why is the speed a max of 100Mbps over cat5?  Why wouldn't it be 1Gbps
> like gigabit ethernet?
> 
Hello,

currently, the 1394b spec only defines FireWire over CAT-5 at S100, that's 
simply the reason why. There is additional work going on to define 1394 at S800 
using Gigabit Ethernet technology, but it will take some time before real 
products exist for this.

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




