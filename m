Message-ID: <A11077E28200D51182EA00D0B77552530566F75D@xin02.india.hp.com>
From: "KR,RAMAPRASAD (HP-India,ex2)" <ramaprasad.kr@hp.com>
Subject: RE: eth1394 link fragmentation
MIME-Version: 1.0
Content-Type: multipart/mixed;
	boundary="----_=_NextPart_000_01C2F39D.F3BB2B20"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 26 05:47:17 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Steve Kinneberg' <kinnebergsteve@acmsystems.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

This message is in MIME format. Since your mail reader does not understand
this format, some or all of this message may not be legible.

------_=_NextPart_000_01C2F39D.F3BB2B20
Content-Type: text/plain;
	charset="iso-8859-1"

Hi Steve,

Attached is a patch which fixes the problem that you have mentioned and we
have also tested the fragmentation handling to some extent. Thanks to your
patch, we only had to change a few small things. Please let me know your
comments on the changes.

[We applied your patch to a 845 version from the linux-2.4 branch and worked
on that code. We are running this on 2.4.20 kernel on x86]

To test the fragmentation handling part, we forced the max_payload to 500
and ran ping -s 1000 .... The receiving side is dumping at ping -s 2500...
We'll debug this further to get that working.

One unrelated change you will see in that attached patch is
ether1394_init_bc() function. This is a new function which contains the same
code from transmit function with respect broadcast_channel initialization.
The change is that this function is being called in the ether1394_open() as
well. 

This had to be done as, in the previous case that was being executed only on
the first transmit. And for some reason, an ARP packet is not being sent out
on "ifup eth1" => the bc initialization stuff not happening until the first
ping starts. And in some of our tests when we started simulataneous pings
from the 2 nodes, we got a crash. Calling that ether1394_init_bc function in
open as well, seemed to solve that problem. But I am not sure whether that's
a correct fix. If we can figure out why an ARP is not being sent on ifup,
then I feel that would be the correct fix.


Cheers,
Rampi


ps: This is the first time I am sending out a patch here. I used "diff
-Naur" command to generate the patch file. Do let me know whether that's
correct.

> -----Original Message-----
> From: Steve Kinneberg [mailto:kinnebergsteve@acmsystems.com]
> Sent: Saturday, March 15, 2003 4:29 AM
> To: Linux1394dev
> Subject: eth1394 link fragmentation
> 
> 
> The good news: the attached patch implements link fragmentation in
> eth1394.  The bad news: it causes kernel OOPS's and haven't even tried
> the fragmentation handling.
> 
> I'm posting this now as implemented as I have to work on 
> something else
> for a few weeks and I want to get this out in the hopes that 
> someone can
> make use of this or could even look at it and maybe find the 
> problem(s)
> with it.
> 
> I have an OOPS dump from both a PowerPC machine and an x86 machine. 
> These OOPS's are very reproducible (just ping the other node) 
> and happen
> in the same place each time.  Even though both OOPS's say that the
> process is syslogd, I don't believe that there is actually a problem
> with that process.  The x86 kernel is a stock 2.4.20 kernel with a
> recent linux-2.4 SVN branch of the ieee1394 code.  The PPC kernel is
> 2.4.21-pre4 from ppckernel.org and the same ieee1394 code as is on the
> x86 box.
> 
> My guess it that I'm doing something blatantly wrong with 
> sk_buffs, like
> freeing it before everyone is done with it, or something like that.
> 
[...snip...snip]


------_=_NextPart_000_01C2F39D.F3BB2B20
Content-Type: application/octet-stream;
	name="link_frag_patch.gz"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
	filename="link_frag_patch.gz"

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
o4IwAAA=

------_=_NextPart_000_01C2F39D.F3BB2B20--



