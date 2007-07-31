Message-ID: <46AF950C.8040203@s5r6.in-berlin.de>
Date: Tue, 31 Jul 2007 22:01:16 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-core: shrink the init function
References: <tkrat.547ee89000c481c3@s5r6.in-berlin.de>	
	<59ad55d30707311027s6c0b6acaoc96d93aee17d463d@mail.gmail.com>	
	<tkrat.77d622bd3156e3d7@s5r6.in-berlin.de>
	<59ad55d30707311211p3c303a30rfe76775b1e756b8d@mail.gmail.com>
In-Reply-To: <59ad55d30707311211p3c303a30rfe76775b1e756b8d@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> I guess it's the big chained || expression that I don't like.  If
> you're worried that one of the functions might return > 0 and thus
> cancel the negative return value of a failing function in my approach,
> we could do ret |= b(); instead and test for <0 at the end.  But
> that's still a bit obscure...  I dunno.  If you don't like the ret |=
> b(); approach, let's just stick with the original code.

a || b || c || d and a < 0 || b < 0 || c < 0 || d < 0 both generate the
leanest code, while the original code has the advantage over all of the
other variants that the bug trace points to the offending call.  On the
other hand, nobody is going to introduce bugs there, so the BUG_ON could
go away entirely.

So, since the optimum is too hard to determine, I leave the code as-is.
-- 
Stefan Richter
-=====-=-=== -=== =====
http://arcgraph.de/sr/



