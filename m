From: "Matt Pujol" <mattp@lsil.com>
Subject: RE: 1394 over 802
Message-Id: <LCEIIHMNDMMNBIKJGOEKAEFMDFAA.mattp@lsil.com>
MIME-Version: 1.0
In-Reply-To: <m365ulo5c8.fsf@lugabout.jhcloos.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 25 21:02:02 2002
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "James H. Cloos Jr." <cloos@jhcloos.com>, Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Hi,

1394b long distance was in consideration long before wireless.    There is a
wireless working group within the 1394 Trade Association that has been in
existance for nearly 2 years now.  There's a spec that they've been working
on that's basically an overlay of 1394 protocol on an 802.11 MAC.  The
(fairly obvious) challenge is distributing cycle time (and cycle start
packets) on a reliable basis.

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
[mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of James
H. Cloos Jr.
Sent: Monday, November 25, 2002 11:46 AM
To: Steve Kinneberg
Cc: Linux1394dev
Subject: Re: 1394 over 802


>>>>> "Steve" == Steve Kinneberg <kinnebergsteve@acmsystems.com> writes:

>> How much work would be required to add 1394 over 802 support to
>> linux?

Steve> I would suspect that it would be nearly impossible.  While 1394
Steve> asynchronous transmission could probably be legitimately done
Steve> over an 802 network, isochronous, IMHO, would not be feasible.

Steve> Personally, I'm not sure what the use of 1394 over 802 would
Steve> be.

>>>From what I've read about 1394, 1394 over 802 was the primary method
of long distance extension prior to 1394b's l-d additions.  That is
why I considered it.

-JimC



-------------------------------------------------------
This SF.net email is sponsored by: Get the new Palm Tungsten T
handheld. Power & Color in a compact size!
http://ads.sourceforge.net/cgi-bin/redirect.pl?palm0002en
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel




