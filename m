From: "Matt Pujol" <mattp@lsil.com>
Subject: RE: 1394 over 802
Message-Id: <LCEIIHMNDMMNBIKJGOEKOEFPDFAA.mattp@lsil.com>
MIME-Version: 1.0
In-Reply-To: <m3wun0cpmg.fsf@lugabout.jhcloos.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 26 09:07:01 2002
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "James H. Cloos Jr." <cloos@jhcloos.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Oh...duh...1394b and gig ethernet share the same PHY technology, that's it
(similar to the way they did Serial ATA).  There's no protocol overlay with
802.3 at all.  On the wire, the packets are all 1394.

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
From: James H. Cloos Jr. [mailto:cloos@jhcloos.com]
Sent: Tuesday, November 26, 2002 8:33 AM
To: Matt Pujol
Cc: Linux1394dev
Subject: Re: 1394 over 802


>>>>> "Matt" == Matt Pujol <mattp@lsil.com> writes:

Matt> Hi, 1394b long distance was in consideration long before
Matt> wireless. ...
Matt> basically an overlay of 1394 protocol on an 802.11 MAC.

Actually I was refering to 802.3 (specifically fast ethernet, gig
ether and 10gig ether) rather than 802.11.

-JimC




