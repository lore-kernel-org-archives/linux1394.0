Message-ID: <476564C1.9020308@joow.be>
Date: Sun, 16 Dec 2007 18:47:45 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: dropped cycles not reported by libraw1394
References: <47643227.2030103@joow.be>	<1197754259.27414.34.camel@pisces.mit.edu>
	<4765351A.7070402@joow.be>
In-Reply-To: <4765351A.7070402@joow.be>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

Pieter Palmers wrote:
> David Moore wrote:
>> On Sat, 2007-12-15 at 20:59 +0100, Pieter Palmers wrote:
>>> Hi all,
>>>
>>> I'm experiencing some weird behavior on libraw1394. It looks as if there 
>>> are cycles skipped without libraw1394 setting the dropped parameter of 
>>> the callback to a nonzero value.
>>> system is unbuntu gutsy,
>>> Linux ox-D820 2.6.22-14-rt #1 SMP PREEMPT RT Mon Oct 15 01:05:51 GMT 
>>> 2007 i686 GNU/Linux
>>> old stack
>>> libraw1394 1.3.0
>>>
>> Yes, I recall having this problem several months ago in some code I was
>> working on.  After digging down into the kernel code, I think I came to
>> the conclusion that the "dropped" argument is not actually used to store
>> the number of dropped packets.  If I remember correctly, it actually
>> only tells you if the DMA program has stopped and restarted again due to
>> a user-induced buffer overrun.
>>
>> I don't think there is a general purpose way of discovering dropped
>> packets.  You need to rely on your higher-level protocol.
>>
>> Someone please correct me if I'm wrong though.
> 
> If we assume that the device is sending a packet on every cycle (which 
> it is), and the DMA hasn't restarted, there is no reason for libraw not 
> to present the packet to my program.
> 
> Unless it wasn't received correctly or the host controller has some 
> issues. Or a bug in libraw.
> 
> I'm going to try another cable and another host controller.

I have some more debugging info:

I added some debug lines in iso.c:

in hpsb_iso_xmit_queue_packet:
	...
	/* increment cursors */
	iso->first_packet = (iso->first_packet + 1) % iso->buf_packets;
	iso->xmit_cycle = (iso->xmit_cycle + 1) % 8000;
	DBGMSG("que cy %d", iso->xmit_cycle);
	iso->n_ready_packets--;
	...
and
void hpsb_iso_packet_received(...)
{
	unsigned long flags;
	spin_lock_irqsave(&iso->lock, flags);
	DBGMSG("rcv cy %u", cycle);
...


Yielding the following output:

[102109.529581] iso:rcv cy 853
[102109.531668] ohci1394: fw-host0: IntEvent: 00000040
[102111.915938] iso:que cy 870
[102111.916167] iso:que cy 871
[102111.916181] iso:que cy 872
[102111.916195] iso:que cy 873
[102111.916209] iso:que cy 874
[102109.532165] ohci1394: fw-host0: IntEvent: 00000040
[102111.916414] iso:que cy 881
[102111.916417] iso:que cy 882
[102111.916431] iso:que cy 883
[102111.916435] iso:que cy 884
[102109.533127] ohci1394: fw-host0: IntEvent: 00000040
[102109.533255] ohci1394: fw-host0: IntEvent: 00000080
[102109.533270] iso:rcv cy 854

and my app logs:

3430897715: Warning (StreamProcessor.cpp)[ 460] getPacket: Requesting 
packet for cycle 0869 which is in the past (now=0871cy)
3430897874: Warning (StreamProcessor.cpp)[ 460] getPacket: Requesting 
packet for cycle 0870 which is in the past (now=0872cy)
3430897909: Warning (StreamProcessor.cpp)[ 460] getPacket: Requesting 
packet for cycle 0871 which is in the past (now=0872cy)
3430897941: Warning (StreamProcessor.cpp)[ 460] getPacket: Requesting 
packet for cycle 0872 which is in the past (now=0873cy)
3430898353: Warning (StreamProcessor.cpp)[ 423] getPacket: (0x80914c0) 
dropped 6 packets on cycle 884 (last_cycle=877, dropped=0)

So what seems to happen is that the queueing of packets is delayed for 
too long.

Handler info:
   Handler type................: Receive
   Port, Channel...............:  0,  2
   Buffer, MaxPacketSize, IRQ..:  400,  168,   21

   Handler type................: Transmit
   Port, Channel...............:  0,  3
   Buffer, MaxPacketSize, IRQ..:   63,  232,   21
   Speed, PreBuffers...........:  2,  0


The dmesg seems to support this. Note how it takes approx 100 cycles for 
the queue handler to be activated. Notwithstanding the fact that I use a 
poll() on the fd's of all libraw handlers:
     // bypass if no handlers are registered

     err = poll (m_poll_fds_shadow, m_poll_nfds_shadow, m_poll_timeout);

     ...

     for (i = 0; i < m_poll_nfds_shadow; i++) {
	...
         if(m_poll_fds_shadow[i].revents & (POLLIN)) {
             m_IsoHandler_map_shadow[i]->iterate();
         }
     }
This should cause both receive and xmit handlers to be iterated. (note: 
I see similar behavior when using a separate thread to poll and iterate 
each handler.)

The dmesg log:
[102109.520908] ohci1394: fw-host0: IntEvent: 00000040
[102109.520971] iso:que cy 830
[102109.521106] iso:que cy 831
[102109.521110] iso:que cy 832
[102109.521123] iso:que cy 833
[102109.521137] iso:que cy 834
[102109.521281] ohci1394: fw-host0: IntEvent: 00000040
[102109.521340] iso:que cy 835
[102109.521344] iso:que cy 836
[102109.521348] iso:que cy 837
[102109.521351] iso:que cy 838
[102109.521549] iso:que cy 839
[102109.521553] iso:que cy 840
[102109.521557] iso:que cy 841
[102109.521560] iso:que cy 842
[102109.521755] iso:que cy 843
[102109.521759] iso:que cy 844
[102109.521763] iso:que cy 845
[102109.521766] iso:que cy 846
[102109.521843] iso:que cy 847
[102109.521846] iso:que cy 848
[102109.521867] ohci1394: fw-host0: IntEvent: 00000040
[102109.521959] iso:que cy 849
[102109.521963] iso:que cy 850
[102109.522097] iso:que cy 851
[102109.522100] iso:que cy 852
[102109.522104] iso:que cy 853
[102109.522108] iso:que cy 854
[102109.522184] iso:que cy 855
[102109.522188] iso:que cy 856
[102109.522216] ohci1394: fw-host0: IntEvent: 00000080
[102109.522306] iso:que cy 857
[102109.522310] iso:que cy 858
[102109.523516] ohci1394: fw-host0: IntEvent: 00000040
[102109.523655] iso:que cy 859
[102109.523659] iso:que cy 860
[102109.523664] iso:que cy 861
[102109.523668] iso:que cy 862
[102109.523801] iso:que cy 863
[102109.523806] iso:que cy 864
[102109.523811] iso:que cy 865
[102109.523816] iso:que cy 866
[102109.523917] iso:que cy 867
[102109.523922] iso:que cy 868
[102109.523927] iso:que cy 869
[102109.523947] iso:rcv cy 764
[102109.523949] iso:rcv cy 765
[102109.523952] iso:rcv cy 766
[102109.523954] iso:rcv cy 767
[102109.523957] iso:rcv cy 768
[102109.523959] iso:rcv cy 769
[102109.523961] iso:rcv cy 770
[102109.523964] iso:rcv cy 771
[102109.523967] iso:rcv cy 772
[102109.523969] iso:rcv cy 773
[102109.523971] iso:rcv cy 774
[102109.523973] iso:rcv cy 775
[102109.523977] iso:rcv cy 776
[102109.523979] iso:rcv cy 777
[102109.523981] iso:rcv cy 778
[102109.523982] iso:rcv cy 779
[102109.523984] iso:rcv cy 780
[102109.523985] iso:rcv cy 781
[102109.523987] iso:rcv cy 782
[102109.523988] iso:rcv cy 783
[102109.523989] iso:rcv cy 784
[102109.523991] iso:rcv cy 785
[102109.523992] iso:rcv cy 786
[102109.523994] iso:rcv cy 787
[102109.523995] iso:rcv cy 788
[102109.523997] iso:rcv cy 789
[102109.523999] iso:rcv cy 790
[102109.524001] iso:rcv cy 791
[102109.524003] iso:rcv cy 792
[102109.524006] iso:rcv cy 793
[102109.526089] ohci1394: fw-host0: IntEvent: 000000c0
[102109.526101] iso:rcv cy 794
[102109.526103] iso:rcv cy 795
[102109.526106] iso:rcv cy 796
[102109.526109] iso:rcv cy 797
[102109.526111] iso:rcv cy 798
[102109.526113] iso:rcv cy 799
[102109.526116] iso:rcv cy 800
[102109.526117] iso:rcv cy 801
[102109.526119] iso:rcv cy 802
[102109.526120] iso:rcv cy 803
[102109.526122] iso:rcv cy 804
[102109.526123] iso:rcv cy 805
[102109.526125] iso:rcv cy 806
[102109.526128] iso:rcv cy 807
[102109.526130] iso:rcv cy 808
[102109.526132] iso:rcv cy 809
[102109.526134] iso:rcv cy 810
[102109.526135] iso:rcv cy 811
[102109.526137] iso:rcv cy 812
[102109.526138] iso:rcv cy 813
[102109.526140] iso:rcv cy 814
[102109.526141] iso:rcv cy 815
[102109.526144] iso:rcv cy 816
[102109.526146] iso:rcv cy 817
[102109.526149] iso:rcv cy 818
[102109.526151] iso:rcv cy 819
[102109.526154] iso:rcv cy 820
[102109.526156] iso:rcv cy 821
[102109.526159] iso:rcv cy 822
[102109.526161] iso:rcv cy 823
[102109.528152] ohci1394: fw-host0: IntEvent: 00000040
[102109.529133] ohci1394: fw-host0: IntEvent: 00000040
[102109.529509] ohci1394: fw-host0: IntEvent: 000000c0
[102109.529522] iso:rcv cy 824
[102109.529524] iso:rcv cy 825
[102109.529527] iso:rcv cy 826
[102109.529530] iso:rcv cy 827
[102109.529532] iso:rcv cy 828
[102109.529535] iso:rcv cy 829
[102109.529536] iso:rcv cy 830
[102109.529538] iso:rcv cy 831
[102109.529539] iso:rcv cy 832
[102109.529541] iso:rcv cy 833
[102109.529542] iso:rcv cy 834
[102109.529544] iso:rcv cy 835
[102109.529546] iso:rcv cy 836
[102109.529549] iso:rcv cy 837
[102109.529551] iso:rcv cy 838
[102109.529553] iso:rcv cy 839
[102109.529556] iso:rcv cy 840
[102109.529558] iso:rcv cy 841
[102109.529561] iso:rcv cy 842
[102109.529563] iso:rcv cy 843
[102109.529565] iso:rcv cy 844
[102109.529566] iso:rcv cy 845
[102109.529568] iso:rcv cy 846
[102109.529569] iso:rcv cy 847
[102109.529571] iso:rcv cy 848
[102109.529572] iso:rcv cy 849
[102109.529574] iso:rcv cy 850
[102109.529576] iso:rcv cy 851
[102109.529578] iso:rcv cy 852
[102109.529581] iso:rcv cy 853
[102109.531668] ohci1394: fw-host0: IntEvent: 00000040
[102111.915938] iso:que cy 870
[102111.916167] iso:que cy 871
[102111.916181] iso:que cy 872
[102111.916195] iso:que cy 873
[102111.916209] iso:que cy 874
[102109.532165] ohci1394: fw-host0: IntEvent: 00000040
[102111.916414] iso:que cy 881
[102111.916417] iso:que cy 882
[102111.916431] iso:que cy 883
[102111.916435] iso:que cy 884
[102109.533127] ohci1394: fw-host0: IntEvent: 00000040
[102109.533255] ohci1394: fw-host0: IntEvent: 00000080


I'll keep on digging, but if anyone has an idea...

Greets,

Pieter



