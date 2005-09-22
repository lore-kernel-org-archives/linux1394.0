Message-ID: <433341F7.7090902@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 'signed char tcode' vs 'unsigned char tcode'
References: <20050922224908.GC1114@conscoop.ottawa.on.ca>
In-Reply-To: <20050922224908.GC1114@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Sep 22 16:46:30 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jody McIntyre <scjody@modernduck.com>, Dan Dennedy <dan@dennedy.org>

Jody McIntyre wrote:
> On July 7, Dan Dennedy committed a fix to SVN making tcode an unsigned
> char.  See r1295.
> 
> Also on July 7, Linus committed a fix to his tree making tcode a signed
> char.  See
> http://marc.theaimsgroup.com/?l=git-commits-head&m=112070205320367&w=2
> 
> Does anyone have any strong feelings as to which is "correct"?  It
> doesn't make any difference to the operation of the code.
> 
> I'm inclined to go with Dan's version for consistency.

Both versions are valid. Ours is nicer to look at. :-)
-- 
Stefan Richter
-=====-=-=-= =--= =-===
http://arcgraph.de/sr/



