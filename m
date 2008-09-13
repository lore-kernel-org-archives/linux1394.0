Message-ID: <48CB8730.3080404@s5r6.in-berlin.de>
Date: Sat, 13 Sep 2008 11:26:08 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 3/3] firewire: Consolidate packet-per-buffer payloads
References: <1219726887.9741.32.camel@pisces.mit.edu>
	<48CB7A60.3080506@s5r6.in-berlin.de>
In-Reply-To: <48CB7A60.3080506@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> I now tested this patch with dvgrab 3.1 + libiec61883 v1.1.0 + 
> libraw1394 v2.0.0 + miniDV camcorder + OHCI 1.0 Agere FW323 on x86-64 as 
> well.  Alas dvgrab immediately fails with segmentation fault.  The 
> kernel log contains:
> dvgrab[12720] general protection ip:7f69469f0af7 sp:41c14e90 error:0 in 
> libiec61883.so.0.1.0[7f69469e9000+c000]
> 
> Coriander continues to work with the same controller and Unibrain Fire-i.

Same on x86-32:
   - dvgrab keeps working through OHCI 1.1 VIA VT6307
   - dvgtab segfaults with OHCI 1.0 NEC controller

dvgrab[13466]: segfault at b0936a4c ip b7c62e7c sp b089412c error 6 in 
libc-2.6.1.so[b7bf7000+123000]
-- 
Stefan Richter
-=====-==--- =--= -==-=
http://arcgraph.de/sr/



