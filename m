Message-Id: <200305011133.h41BXsj6024530@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: sbp2: initial bus scan gone
In-Reply-To: <20030430062947.GA14104@codepoet.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May  1 04:35:03 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

>> What reason was given for not accepting the patch?
> 
> Here is the relevant discussion on the linux-scsi list:
> http://marc.theaimsgroup.com/?t=103457426200002&r=1&w=2

The part of the discussion about userland as glue between kernel
drivers missed the case when there is no root filesystem mounted.
-- 
Stefan Richter
-=====-=--== -=-= ----=
http://arcgraph.de/sr/




