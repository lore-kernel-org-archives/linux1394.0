From: Manish Singh <manish.singh@oracle.com>
Subject: Re: SBP-2 target mode (was Re: (no subject))
Message-ID: <20030731204939.GA3218@ca-server1.us.oracle.com>
Reply-To: Manish Singh <manish.singh@oracle.com>
References: <5586DDC4D6DEF04CA34515FCDA8B718CCD14@ntexchange.fillfactory.com> <200307302008.h6UK8ciR024695@hirsch.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200307302008.h6UK8ciR024695@hirsch.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 31 13:50:11 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Pieter.Willems@fillfactory.com, linux1394-devel@lists.sourceforge.net

On Wed, Jul 30, 2003 at 10:10:37PM +0200, Stefan Richter wrote:
> On 30 Jul, Pieter Willems wrote:
> > Is there anybody who has been working on this or who can tell me how to
> > start with this?
> 
> There is indeed someone working on SBP-2 target mode... but I
> can't remember who.

That would be me... I have some sources up at:

http://oss.oracle.com/projects/endpoint/

It generally works, but has some performance issues, which I have some ideas
how to fix.
 
> Apart from a SBP-2 target server, which can perhaps reside in
> user space, there is some functionality in the base driver
> needed. Part of this is covered by the ongoing work in the
> config-rom branch.

Yeah, I'm waiting for that. Right now I have a hacky thing in place which
makes broad assumptions about way the driver sets up the config rom.

-Manish



