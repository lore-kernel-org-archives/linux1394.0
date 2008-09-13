Subject: Re: [PATCH 3/3] firewire: Consolidate packet-per-buffer payloads
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <48CB7A60.3080506@s5r6.in-berlin.de>
References: <1219726887.9741.32.camel@pisces.mit.edu>
	<48CB7A60.3080506@s5r6.in-berlin.de>
Date: Sat, 13 Sep 2008 10:11:04 -0700
Message-Id: <1221325864.3323.3.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, 2008-09-13 at 10:31 +0200, Stefan Richter wrote:

> Sparse points out that this needs to be
> 		last->transfer_status = cpu_to_le16(1);
> right?
> 

It actually doesn't matter because it just has to be non-zero, but might
as well change it for consistency.

> I now tested this patch with dvgrab 3.1 + libiec61883 v1.1.0 + 
> libraw1394 v2.0.0 + miniDV camcorder + OHCI 1.0 Agere FW323 on x86-64 as 
> well.  Alas dvgrab immediately fails with segmentation fault.  The 
> kernel log contains:
> dvgrab[12720] general protection ip:7f69469f0af7 sp:41c14e90 error:0 in 
> libiec61883.so.0.1.0[7f69469e9000+c000]
> 

Okay -- could you run that through gdb and get a backtrace?

Thanks,
David




