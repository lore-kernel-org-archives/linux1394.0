Message-ID: <44175A18.3040008@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC] Broken SBP-2 devices
References: <m33bhll3k9.fsf_-_@localhost.localdomain>	<4416B19F.7040601@s5r6.in-berlin.de>	<m3irqhxjw1.fsf@localhost.localdomain>	<4416E069.9000702@s5r6.in-berlin.de> <m3d5goy7yw.fsf@localhost.localdomain>
In-Reply-To: <m3d5goy7yw.fsf@localhost.localdomain>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 14 16:09:02 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mathieu Chouquet-Stringer <ml2news@free.fr>
Cc: linux1394-devel@lists.sourceforge.net, bcollins@debian.org

Mathieu Chouquet-Stringer wrote:
> What about the following?

OK, if this patch works for you then I'd like to merge this with patch 
"sbp2: consolidate workarounds" since Jody didn't apply that one yet to 
his tree. Keeps the history shorter :-) and I'd like to redo some 
comments, log messages, module parameters, and keep it reasonably brief.

Of course I still wonder...

> I haven't had time to try 2.6.12 or 2.6.13 yet. They're compiled, I just
> have to reboot my box now...

...if the issue was not reported before because no iPod owner tested 
more recent kernels yet, or because your iPod model is a very special 
one. Which generation of iPod do you have?
-- 
Stefan Richter
-=====-=-==- --== -====
http://arcgraph.de/sr/



