From: Mathieu Chouquet-Stringer <mathieu@newview.com>
Subject: Re: status of 1394 in 2.5
Message-ID: <20021212214849.GA27989@shookay.newview.com>
References: <20021211215815.GA1087@shookay.newview.com> <200212122140.gBCLefmj017070@hirsch.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200212122140.gBCLefmj017070@hirsch.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec 12 13:49:05 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, Dec 12, 2002 at 10:44:25PM +0100, Stefan Richter wrote:
> On 11 Dec, Mathieu Chouquet-Stringer wrote:
> > is there any procedure to unplug a sbp2 device (umount it
> > and ...)?
> 
> 1. umount ...
> 2. unplug the drive
> 3. rescan-scsi-bus.sh -r
> 
> The nodemgr may trip over invalid pointers sometimes when nodes
> are added or removed.

Ok so there's really something bad somewhere...
-- 
Mathieu Chouquet-Stringer              E-Mail : mathieu@newview.com
    It is exactly because a man cannot do a thing that he is a
                      proper judge of it.
                      -- Oscar Wilde



