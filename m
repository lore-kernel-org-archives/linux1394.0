Subject: Re: [PATCH] libraw1394: documentation clarification
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <200504052311.j35NBoc9010225@einhorn.in-berlin.de>
References: <200504052311.j35NBoc9010225@einhorn.in-berlin.de>
Message-Id: <1112811325.7324.7.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  6 11:17:13 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Wed, 2005-04-06 at 01:15 +0200, Stefan Richter wrote:
> (use this instead of the previously posted patch)
> 
> - clarify inline documentation of 10 functions: physical IDs
> - proper use of terms 'physical ID', 'node ID' in documentation

What I see in the patch is exclusive use of "Physical ID." All of the
functions you changed require a Node ID; they will not work if only
supplied a Phy ID.





