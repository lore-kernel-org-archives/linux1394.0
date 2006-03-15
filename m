Subject: Re: [RFC] Broken SBP-2 devices
References: <m33bhll3k9.fsf_-_@localhost.localdomain>
	<4416B19F.7040601@s5r6.in-berlin.de>
	<m3irqhxjw1.fsf@localhost.localdomain>
	<4416E069.9000702@s5r6.in-berlin.de>
	<m3d5goy7yw.fsf@localhost.localdomain>
	<44175A18.3040008@s5r6.in-berlin.de>
From: Mathieu Chouquet-Stringer <ml2news@free.fr>
In-Reply-To: <44175A18.3040008@s5r6.in-berlin.de>
Message-ID: <m38xrcxg7i.fsf@localhost.localdomain>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 15 00:32:06 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, bcollins@debian.org

stefanr@s5r6.in-berlin.de (Stefan Richter) writes:
> OK, if this patch works for you then I'd like to merge this with patch
> "sbp2: consolidate workarounds" since Jody didn't apply that one yet to his
> tree. Keeps the history shorter :-) and I'd like to redo some comments, log
> messages, module parameters, and keep it reasonably brief.

Sounds good.

> ...if the issue was not reported before because no iPod owner tested more
> recent kernels yet, or because your iPod model is a very special one.

I would guess most people use USB (I only have USB 1.1 ports so it's not
really an option).

> Which generation of iPod do you have?

That's an iPod photo (so that would make it a 4th gen IIRC). One thing I've
noticed though is that firmware upgrade on the ipod usually tends to break
(or fix) stuff at the firewire level. This is my 3rd ipod and I recall at
some point, after a firmware upgrade on the ipod, I started getting errors
like "Buffer I/O error", after some time, Apple issued a new firmware and that
solved it (ie same kernel version on the linux side).

-- 
Mathieu Chouquet-Stringer



