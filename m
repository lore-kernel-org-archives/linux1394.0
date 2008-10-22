Message-ID: <48FF2227.7090805@joow.be>
Date: Wed, 22 Oct 2008 14:52:55 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: ieee1394: Async traffic issues, FCP concurrency problems
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Hi all,

I'm trying to debug some issues we see with ffado. There are two of 
them, one is a race condition type of bug, and another is more conceptual.

First:

Consider the following dump that results from a raw1394_write call:

[16955.564000] ieee1394 0:     send packet, tl: 10, tc: 1, FFC1->FFC0 at 
S400: ffc14110 ffc0ffff f0000b00 000c0000
[16956.304000] ieee1394 1: received packet, tl: 10, tc: 2, FFC0->FFC1 
      : ffc04120 ffc10000 00000000
[16956.304000] ieee1394: unsolicited response packet received - no 
tlabel match

how can this happen? Obviously there is something wrong since we do 
expect a response packet. I'm investigating it, but I thought I'd throw 
it at the list to see if anyone has inspiration.

The second issue is that the FCP response memory area is not protected 
against multiple concurrent accesses. If I have two libraw1394 users 
that both issue FCP requests, everything goes haywire since the 1394 
address space for FCP is written by the two responses at the same time. 
At least that's how it seems to be. I still have to investigate that 
too, but again, comments are welcome.

Greets,

Pieter



