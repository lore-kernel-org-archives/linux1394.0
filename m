From: "Michael Scholles" <scholles@ipms.fraunhofer.de>
MIME-Version: 1.0
Subject: Re: How to dump AV/C commands??
Reply-to: michael.scholles@ipms.fraunhofer.de
Message-ID: <3F2E42DF.21666.D19DA7@localhost>
In-reply-to: <200308031211.38466.bhards@bigpond.net.au>
References: <1059789346.11569.7.camel@dell>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Aug  4 02:25:02 2003
Content-type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: 7bit
Content-description: Mail message body
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

On 3 Aug 2003 at 12:11, Brad Hards wrote:
>
> 
> On Sat, 2 Aug 2003 11:55 am, Steve Kinneberg wrote:
> > The PCILynx chip is capable of being placed in a mode where it can
> > capture all FireWire packets, but the Linux driver for that chip does
> > not support that feature.
> Does this mean that the OHCI chips cannot be placed in such a promiscuous 
> mode?
> 
Yes, OHCI spec forbids this snooping mode.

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




