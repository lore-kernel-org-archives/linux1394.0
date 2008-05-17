From: "Ben Backx" <ben@bbackx.com>
References: <200803041422.59490.jwilson@redhat.com>	<47CDAD6C.1060206@s5r6.in-berlin.de>	<001c01c8b762$d5475900$7fd60b00$@com>	<482DBEAF.4000106@s5r6.in-berlin.de>
	<002901c8b79c$aac3f7d0$004be770$@com>
	<482E08F8.7050806@s5r6.in-berlin.de>
	<482E0CC2.50200@s5r6.in-berlin.de>
	<482E0EE9.9000503@s5r6.in-berlin.de>
In-Reply-To: <482E0EE9.9000503@s5r6.in-berlin.de>
Subject: RE: Read Configuration Rom
Date: Sat, 17 May 2008 12:21:10 +0200
Message-ID: <002901c8b807$ba9ecbb0$2fdc6310$@com>
MIME-Version: 1.0
Content-Language: en-gb
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> -----Original Message-----
> From: Stefan Richter [mailto:stefanr@s5r6.in-berlin.de]
> Sent: 17 May 2008 00:47
> To: Ben Backx
> Cc: linux1394-devel@lists.sourceforge.net
> Subject: Re: Read Configuration Rom
> 
> I wrote:
> > Read this straight-forward source code together with the SBP-2 spec
> > chapter 7.  You can get this spec at
> > http://www.t10.org/ftp/t10/drafts/sbp2/sbp2r04.pdf
> 
> One more PS:  The beginning of SBP-2 chapter 7 even has a short general
> intro into Configuration ROM.  So if you don't have Anderson's book or
> IEEE 1212 (and if the AV/C specs don't explain it or you don't have
> those either), then you should at least have a quick look into this
> chapter of SBP-2.  It has got pictures.  ;-)

Pictures, jiepie :-)
/me likes

If I got it right, the rom structure looks like this:

Bus information block
Root directory
- Unit directory
-- Textual Leaf containing the brand
-- Textual Leaf containing the model name

So, now I just have to figure out how to read the second textual leaf.
That's done in the examples you already mentioned, so that should be doable
:-)

Again: thanks for all the help, you saved me tonnes of time.


Regards,
Ben




