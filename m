Message-ID: <27dd34e60812142113n166c47e6g8cada1fde9619895@mail.gmail.com>
Date: Sun, 14 Dec 2008 21:13:14 -0800
From: "Dan Dennedy" <dan@dennedy.org>
Sender: ddennedy@gmail.com
Subject: Re: Iterating the FFADO iso handlers on Juju
In-Reply-To: <1229298605.3300.4.camel@localhost.localdomain>
MIME-Version: 1.0
References: <mailman.289918.1228948683.15241.linux1394-devel@lists.sourceforge.net>
	<200812102244.mBAMi66h021835@turbo.physics.adelaide.edu.au>
	<27dd34e60812102041l49126817n10408302eaaea816@mail.gmail.com>
	<4945805D.8040803@s5r6.in-berlin.de>
	<1229298605.3300.4.camel@localhost.localdomain>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dcm@acm.org
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sf.net, Jonathan Woithe <jwoithe@localhost>

On Sun, Dec 14, 2008 at 3:50 PM, David Moore <dcm@mit.edu> wrote:
> On Sun, 2008-12-14 at 22:53 +0100, Stefan Richter wrote:
>
>> One thing which may play a role is how the cycle counter is passed up
>> from the kernel to userspace.
>>

libiec61883's DV code is not using the cycle argument.

> It is also possible that the "dropped" counter of libraw1394 may be
> misused.  In general, it is impossible to reliably detect dropped iso
> packets since there are numerous causes:  PCI bus contention, OHCI FIFO
> overflow, device problems.  If dvgrab is relying on this "dropped"
> counter, it may very well make mistakes.  Any reliable detection of
> dropped packets would have to rely on the contents of the DV stream
> only.

The DV code is using stream inspection. It counts the number of full
packets from one packet indicating frame start to the next. There is a
set number of packets for PAL vs. NTSC. Then, it reports it to the
application callback any discrepancy, and dvgrab simply reports it to
the user.

-- 
+-DRD-+



