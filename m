Message-ID: <40A3D323.50708@key.net>
From: Travis Griggs <tgriggs@key.net>
MIME-Version: 1.0
Subject: Re: one card, two card, good card, bad card
References: <40A3AEBC.60904@key.net> <1084469357.18162.30.camel@noodles>
In-Reply-To: <1084469357.18162.30.camel@noodles>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May 13 13:06:05 2004
Content-Type: text/plain;
	charset="us-ascii";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

Jeffrey W. Baker wrote:
> On Thu, 2004-05-13 at 10:22, Travis Griggs wrote:
>  > Are there any resources for determining what 1394 cards work well, and
>  > which don't under Linux? Our methodology has been to buy a couple of
>  > them and then thrash them. Our thrashing of them involves doing lots of
>  > xmit/recv over multiple isoc channels. It would be cool if there were
>  > some sort of database of how well different cards held up under
>  > different scenarios.
>  >
>  > I'm curious of others have found the ultimate rock solid 1394 card under
>  > Linux for lots of parallel isoc recv and xmit?
> 
> If you posted your program to this list, I bet you would have an instant
> database.

Maybe I'll do that. The problem is, these tests require at least two 
cards, preferrably in two PCs, so that you can thrash back and forth. 
How many people are in the situation to run that kind of program?

Ben, thanks for the link to the compatibility list. It's impressively 
long. Unfortunately, there's no way to know just what worked great about 
them. For example, I've had cards that can write 8 channels 
simultaneously saturating the bus for hours, but can't seem to read and 
write at the same time. It is a good point to at least filter it down up 
front though. Thanks again.

-- 
Travis Griggs
Objologist
Key Technology
Achille's Heel?!?! What about "Goliath's Forehead"

-----------------------------------------
This email message is intended only for the addressee(s) and contains
information that may be confidential to and/or copyrighted by Key
Technology.  If you are not the intended recipient, please notify the
sender by reply email and immediately delete this email.  Use, disclosure
or reproduction of this email by anyone other than the intended
recipient(s) is strictly prohibited.  Any views expressed in the email are
those of the individual sender unless the sender expressly states them to
be the views of Key Technology.  No representation is made that this email
or any attachments are free of viruses.  Virus scanning is recommended and
is the responsibility of the recipient.




