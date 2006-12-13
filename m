Message-ID: <458089A4.9060102@s5r6.in-berlin.de>
Date: Thu, 14 Dec 2006 00:15:48 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: isochronous receives?
References: <AccTUZEOi7v6J84+R+eLGKj8lA2txQAz+0pA>	<DD2010E58E069B40886650EE617FCC0CBA8EC9@digeo-mail1.digeo.com>
	<e6babb600612130630y341aaadehb0436ade65ea6f7d@mail.gmail.com>
	<45804615.3060004@s5r6.in-berlin.de>
In-Reply-To: <45804615.3060004@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Robert Crocombe <rcrocomb@gmail.com>
Cc: Keith Curtis <Keith.Curtis@digeo.com>, linux1394-devel <linux1394-devel@lists.sourceforge.net>, linux-kernel <linux-kernel@vger.kernel.org>

I wrote:
> /* can be used for tag = 0...3 and ORed together for multiple tags */
> #define RAW1394_IR_MATCH_TAG(tag)   (1<<((tag)&3))

PS: or  ((tag)>>2 ? 0 : 1<<(tag))  or just  (1<<(tag))

> #define RAW1394_IR_MATCH_ALL_TAGS   -1

-- 
Stefan Richter
-=====-=-==- ==-- -===-
http://arcgraph.de/sr/



