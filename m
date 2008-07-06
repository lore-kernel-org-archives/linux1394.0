Message-ID: <27dd34e60807061227l63963cbcr3da0ab6270f7ed5e@mail.gmail.com>
Date: Sun, 6 Jul 2008 12:27:55 -0700
From: "Dan Dennedy" <dan@dennedy.org>
Sender: ddennedy@gmail.com
Subject: Re: [PATCH] Plug dir leak and initialize data structs
In-Reply-To: <485806EA.1000600@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <200806171207.47258.jwilson@redhat.com>
	<485806EA.1000600@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Jun 17, 2008 at 11:48 AM, Stefan Richter > Otherwise:  Almost
perfect.  This gets kino going for me too.
>
[...]
> kino: ieee1394io.cc:1416: bool iec61883Writer::Open(bool): Assertion
> `m_handle == 0' failed.
> Aborted

There was also a change I made a while ago in Kino CVS to work with
juju. I do not recall if it fixed this problem specifically:

http://kino.cvs.sourceforge.net/kino/kino/src/ieee1394io.cc?r1=1.58&r2=1.59

-- 
+-DRD-+



