Message-Id: <200310052141.h95LfgOf025384@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [Fwd: LaCie Big Disk Query]
In-Reply-To: <20031005132631.GD802@phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct  5 14:42:08 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On  5 Oct, Ben Collins wrote:
> On Fri, Oct 03, 2003 at 10:41:35PM -0400, Dan Dennedy wrote:
>> what is the status of firewire 800 support
> Things should just work. I've got an S800 LaCie 200gig drive hooked to
> one of my test machines.

The TODO page on the project's site mentions "1394b compati-
bility". If I understand it correctly, this means actually
two work items:

1. Acknowledge that there are 3 additional speed modes (S800,
   S1600, S3200).
   Already done in some of the 1394 drivers, notably with
   respect to asynchronous transmissions as in sbp2 and eth1394.

2. Implement BOSS (overlapped pipelined arbitration).

Right? If so, it would be nice to have the project's TODO list 
going into these details.
-- 
Stefan Richter
-=====-=--== =-=- --=-=
http://arcgraph.de/sr/




