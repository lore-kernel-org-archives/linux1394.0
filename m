Message-ID: <44098135.6040105@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: cpu usage of dma_region_sync_for_cpu
References: <20060301225011.GX1055@surrealistic.net>
In-Reply-To: <20060301225011.GX1055@surrealistic.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Mar  4 04:00:00 2006
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jim Westfall <jwestfall@surrealistic.net>
Cc: linux1394-devel@lists.sourceforge.net

Jim Westfall wrote:
> Hi
> 
> I am using firewire to dump mpeg2 content from an DCT-6200 and notice some 
> very high cpu usage in dma_region_sync_for_cpu().  On my p3 733mhz box its 
> taking 50% of the cpu while dumping content.
> 
> It seem directly related to the number of buf_packets setup with 
> raw1394_iso_recv_init(), which the documentation suggests between 
> 2000-16000.  For my computer for every 1000 buf_packets the cpu time goes 
> up 7%.  I have been testing with 7000 buf_packets which is getting it to 
> 50% on my cpu.
> 
> Profiling through timer interrupt
> samples  %        diff %    app name                 symbol name
> 25273    50.1438        0   vmlinux                  dma_region_sync_for_cpu
> 22056    43.7610        0   vmlinux                  default_idle
> ...
> 

I have been profiling the ieee1394 code too, and I noticed that 
especially hpsb_iso_xmit_queue_packet was very CPU consuming. When doing 
source code annotation most CPU use was concentrated on the modulo 
operator. Apparently it gives a huge performance penalty (googling 
around confirms this), and it is used quite oftenly.

Quite a lot it is used to implement a modulo counter like this:

cntr = (cntr++) % 8000;

especially within packet callbacks this is bad (at least on my AthlonXP 
system)

I've replaced all these counters with code like this:

cntr++;
if (cntr==8000)
	cntr=0;

which should work for increment-by-one counters. In certain parts of the 
code this seems to halve the CPU load. I'm also going to see if branch 
prediction guidance directives would help (we know that the branch is 
taken only 1 out of 8000). My current preliminary results show some 
improvement, although it's difficult to quantify.

I'll post a patch and test results once I'm confident about the 
functional operation and I have some evidence that it does lower the CPU 
load.

Pieter

PS: I think this modulo thing also goes for libraw1394 and libiec61883



