Subject: Re: sbp2: initial bus scan gone
From: Benjamin Herrenschmidt <benh@kernel.crashing.org>
In-Reply-To: <200305011133.h41BXsj6024530@hirsch.in-berlin.de>
References: <200305011133.h41BXsj6024530@hirsch.in-berlin.de>
Message-Id: <1051796842.600.3.camel@gaston>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May  1 06:49:41 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, 2003-05-01 at 13:34, Stefan Richter wrote:
> >> What reason was given for not accepting the patch?
> > 
> > Here is the relevant discussion on the linux-scsi list:
> > http://marc.theaimsgroup.com/?t=103457426200002&r=1&w=2
> 
> The part of the discussion about userland as glue between kernel
> drivers missed the case when there is no root filesystem mounted.

Well, in 2.5, there's +/- always one, though what it contains is
another matter...






