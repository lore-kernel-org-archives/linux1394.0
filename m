Message-ID: <40AA82F2.4020507@key.net>
From: Travis Griggs <tgriggs@key.net>
MIME-Version: 1.0
Subject: Re: 2.6.5 broken?
References: <200405182047.i4IKl6lr020677@einhorn.in-berlin.de>
In-Reply-To: <200405182047.i4IKl6lr020677@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May 18 14:42:20 2004
Content-Type: text/plain;
	charset="us-ascii";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> On 17 May, Travis Griggs wrote:
>  > Are there known problems with the 2.6.5 driver code?
> 
> AFAIK, all 1394 driver revisions for 2.[56] have problems (known
> and unknown...), though the current drivers from linux1394.org
> contain less known problems than those released with kernel
> 2.6.5.
> 

OK, thanks. I'll just cross my fingers and hope that 2.6.7 goes a little 
better. :)

>  > 2.6.6 isn't really an option for us, it's got some broken second
>  > hd stuff in it.
> 
> Do you refer to sbp2 or to something unrelated to ieee1394?
> In the latter case, try the newest drivers from the repo. If you
> want to implant them into 2.6.5, you probably need to revert
> patch Rev 1206 which renamed CLEAR_BITMAP to bitmap_zero.

I'm using libraw.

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




