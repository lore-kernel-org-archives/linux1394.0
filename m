Message-Id: <200402042111.i14LBCSq011729@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: raw1394 bandwidth allocation
In-Reply-To: <20040204085816.GA15956@localhost>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  4 13:12:40 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On  4 Feb, Arne Caspari wrote:
> Sure enough streaming devices without allocated resources are bad.
> On the other hand: All DCAM devices and apparently devices not using
> IEC 61883 stream their data without having resources allocated if
> you are using Linux currently.

This is first of all a fault of the application programmers.
But I still believe that the skills of the average application
programmer are not at all a criteria for what functionality is
better implemented in kernel space and what in user space.

Furthermore I would even say that a IEEE 1394 app programmer must
understand what channel & bandwith allocation is even if there
was a kernel that would do it for him.

Just my eur 0.02.

> So nothing becomes worse.

Don't forget added kernel complexity and its implications.
-- 
Stefan Richter
-=====-=-=-- --=- --=--
http://arcgraph.de/sr/




