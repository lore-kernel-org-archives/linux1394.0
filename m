Message-ID: <511CE51B.6090000@bootc.net>
Date: Thu, 14 Feb 2013 13:22:35 +0000
From: Chris Boot <bootc@bootc.net>
MIME-Version: 1.0
Subject: SBP target and performance
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

I've been picking up where I left off with my Firewire SBP target code, 
and I'm looking at trying to get more performance from it. Essentially, 
I think the interrupt load on the target side is severely restricting 
performance, and I'd like some hints on what (if anything) can be done 
to improve this.

First, some notes on my test setup: I have an Apple Xserve (2009) with 
its built-in FW800 adapter (TI XIO2213A/B/XIO2221), and a PCI-e FW800 
adapter (LSI FW643e). I am using libvirt to pass-through the FW adapters 
to a KVM virtual machine, one adapter per virtual machine. The host and 
both VMs are using kernel 3.7.7 at the moment.

I am getting at most 30MB/s raw 'dd' performance, both read and write. 
The initiator is showing 2-3% CPU load total. On the target, things are 
different; 'top' shows about 4% CPU used between both virtual CPUs, but 
load is a steady 0.95-1.05. On the host system, the target VM uses 100% 
of one of the cores it is sitting on.

The target is showing ~9.6K irq/sec, ~12.5K context switches/sec. The 
interrupts are mostly (60%) firewire_ohci, and about 35% rescheduling 
interrupts. 'perf top' shows a lot of time spent in firewire_ohci's 
irq_handler() and the kernel's native_apic_mem_write().

Does anyone have any tips on where to look next, or how I can reduce the 
number of interrupts the target generates / has to process?

Thanks,
Chris

-- 
Chris Boot
bootc@bootc.net




