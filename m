Message-ID: <4370527D.9070906@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: inappropriate use of in_atomic()
References: <20050310204006.48286d17.akpm@osdl.org> <20051107212713.GS14318@conscoop.ottawa.on.ca> <436FE394.4070103@s5r6.in-berlin.de> <20051108012818.GX14318@conscoop.ottawa.on.ca>
In-Reply-To: <20051108012818.GX14318@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov  7 23:25:46 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net

Jody McIntyre wrote:
> On Tue, Nov 08, 2005 at 12:30:28AM +0100, Stefan Richter wrote:
...
>>at least sbp2's in-atomic 
>>usage of hpsb_get_tlabel and its callers has to be eliminated.
> 
> OK, let's try that.  Let me know if you start working on this, and I'll
> do likewise (not sure when I'll have time, but "soon" seems likely :)

I should have something ready for public trial & criticism by the end of 
the week. We will then see if it can be put into production soon.
-- 
Stefan Richter
-=====-=-=-= =-== -=---
http://arcgraph.de/sr/



