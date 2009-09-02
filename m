Message-ID: <4A9E7629.60007@s5r6.in-berlin.de>
Date: Wed, 02 Sep 2009 15:42:01 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Another broken OHCI 1.1 chip. Remove dual buffer code from
	firewire-ohci?
References: <4A7C34A6.3030306@s5r6.in-berlin.de>	
	<1249656488.3886.36.camel@localhost.localdomain>	
	<4A7C7749.9080209@s5r6.in-berlin.de>
	<27dd34e60908101608n46156f3eg62b4b5e360a2e79@mail.gmail.com>
In-Reply-To: <27dd34e60908101608n46156f3eg62b4b5e360a2e79@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, dcm@acm.org

Dan Dennedy wrote on 2009-08-10:
> IEC 61883 streams are variable size. They tend to waver between 2
> sizes due to the empty packets (which still have CIP header), but not
> necessarily.

At this point I'm (still) in the dark how the firewire-cdev interface 
presents streams with interleaved smaller-sized packets to userspace. It 
all seems to work magically although it shouldn't.  (OK, FFADO audio 
capture didn't work at all the last time somebody tried it.  I don't 
remember on which controllers it was tested.)  Maybe we don't hear from 
people who tried it and failed, and the few people who use it 
successfully with camcorders and set-top boxes never get any empty 
packets from their video sources by sheer luck.

For now I only have a single miniDV camcorder as a source of a 61883-2 
stream.  I believe I always only got same sized packets from that one 
when I once logged it a long time ago, though I may remember wrongly or 
tested wrongly.  I don't have a copy of these standards yet, but at 
least [1] says that 61883-2 generally includes empty packets.  Ditto 
with 61883-4 streams i.e. MPEG2-TS.  I'll check what I'm going to get 
from a MPEG2-TS DVB box here, to be driven by the firedtv kernelspace 
driver, and I'll recheck what my camcorder really sends.

Anyway.  /Either/ we need to guarantee that our ABI works predictably 
with variably sized packets, and interoperates with libraw1394 based 
isochronous capture applications --- AFAIU our code we don't guarantee 
this at the moment --- /or/ we need to relegate the firewire-cdev ABI 
for use with fixed size stream formats like IIDC, and implement V4L2 and 
ALSA interfaces for relevant 61883 formats and all FFADO supported 
formats, and disregard support for any nonstandard formats.

[1] M. J. Teener, Higher Level Streaming Standards: Part 1 - IEC 61883, 
http://grouper.ieee.org/groups/802/3/re_study/public/200505/teener_1_0505.pdf
-- 
Stefan Richter
-=====-==--= =--= ---=-
http://arcgraph.de/sr/



