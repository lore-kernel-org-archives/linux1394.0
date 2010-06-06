Message-ID: <4C0BA955.8050006@s5r6.in-berlin.de>
Date: Sun, 06 Jun 2010 15:57:41 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH libraw1394 0/7] misc libraw1394 fixlets
References: <tkrat.d11bf14137977e95@s5r6.in-berlin.de>	<tkrat.0a1f68f373e3e503@s5r6.in-berlin.de>	<20100605202901.24218.qmail@stuge.se>	<201006061109.34853.arnold@arnoldarts.de>
	<20100606091343.24876.qmail@stuge.se>
In-Reply-To: <20100606091343.24876.qmail@stuge.se>
Content-Type: multipart/mixed; boundary="------------060705010308040107050502"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------060705010308040107050502
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Peter Stuge wrote:
> Arnold Krille wrote:
>>>> Alas, after the above commits, I still get one of the following types
>>>> of crashes at jackd shutdown when running on firewire-core and
>>>> -ohci:
>>> Does valgrind help if jack and ffado are built with debug symbols?
>> Valgrind gives jack a very hard time, because inside valgrind there
>> is not enough speed to run realtime.

It does not work too well here on a 2.5 GHz Phenom II but it works ---
with much increased startup time and CPU consumption and a few
occasional but not fatal "xruns".  Rather many xruns with -O0 builds.

> Since the error happens on shutdown, maybe that does not matter.
> 
> 
>> (But its possible to run jack+ffado in valgrind/callgrind :-)
>>
>> You probably mean running inside gdb to get nice backtraces...
> 
> No, I mean valgrind/memcheck, in order to get information about what
> is actually located at the memory addresses.

Valgrind reports
  - "Conditional jump or move depends on uninitialised value(s)" when
    jackd starts the firewire backend
    (may be false positives due to I/O buffers being involved),
  - "Syscall param write(buf) points to uninitialised byte(s)" when
    clients are being attached to or detached from jackd
    (ditto),
  - a few memory leaks when jackd is shut down.
But nothing about double free or list corruption as far as I can tell.
According to the valgrind documentation, a double free should be
reported by valgrind's default tool (memcheck) as "Invalid free".  Also,
the glibc crash log that I always get when jackd was run stand-alone or
from qjackctl simply does not appear when run inside valgrind.

So it seems to be a classic Heisenbug.  I am using valgrind for the
first time and might be Doing It Wrong though.
-- 
Stefan Richter
-=====-==-=- -==- --==-
http://arcgraph.de/sr/

--------------060705010308040107050502
Content-Type: text/plain;
 name="valgrind.log"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="valgrind.log"

$ valgrind /usr/bin/jackd -P66 -dfirewire -r48000 -p256 -n3   
==6841== Memcheck, a memory error detector                                   
==6841== Copyright (C) 2002-2009, and GNU GPL'd, by Julian Seward et al.     
==6841== Using Valgrind-3.5.0 and LibVEX; rerun with -h for copyright info   
==6841== Command: /usr/bin/jackd -P66 -dfirewire -r48000 -p256 -n3           
==6841==                                                                     
jackd 0.118.0                                                                
Copyright 2001-2009 Paul Davis, Stephane Letz, Jack O'Quinn, Torben Hohn and others.
jackd comes with ABSOLUTELY NO WARRANTY                                             
This is free software, and you are welcome to redistribute it                       
under certain conditions; see the file COPYING for details                          

no message buffer overruns
JACK compiled with System V SHM support.
loading driver ..                       
libffado 2.0.0-1836 built May 22 2010 21:15:30
==6841== Thread 7:                            
==6841== Conditional jump or move depends on uninitialised value(s)
==6841==    at 0x6B2BD60: CycleTimerHelper::getCycleTimerTicks(unsigned long) (in /usr/local/lib64/libffado.so.2.0.0)                                                                           
==6841==    by 0x6B2C7D6: CycleTimerHelper::Execute() (in /usr/local/lib64/libffado.so.2.0.0)   
==6841==    by 0x6B45B51: Util::PosixThread::ThreadHandler(void*) (in /usr/local/lib64/libffado.so.2.0.0)                                                                                       
==6841==    by 0x54E92B6: start_thread (in /lib64/libpthread-2.10.1.so)                         
==6841==    by 0x59D28CC: clone (in /lib64/libc-2.10.1.so)                                      
==6841==                                                                                        
==6841== Conditional jump or move depends on uninitialised value(s)                             
==6841==    at 0x6B2BD83: CycleTimerHelper::getCycleTimerTicks(unsigned long) (in /usr/local/lib64/libffado.so.2.0.0)                                                                           
==6841==    by 0x6B2C7D6: CycleTimerHelper::Execute() (in /usr/local/lib64/libffado.so.2.0.0)   
==6841==    by 0x6B45B51: Util::PosixThread::ThreadHandler(void*) (in /usr/local/lib64/libffado.so.2.0.0)                                                                                       
==6841==    by 0x54E92B6: start_thread (in /lib64/libpthread-2.10.1.so)                         
==6841==    by 0x59D28CC: clone (in /lib64/libc-2.10.1.so)                                      
==6841==                                                                                        
==6841== Conditional jump or move depends on uninitialised value(s)                             
==6841==    at 0x6B2C808: CycleTimerHelper::Execute() (in /usr/local/lib64/libffado.so.2.0.0)   
==6841==    by 0x6B45B51: Util::PosixThread::ThreadHandler(void*) (in /usr/local/lib64/libffado.so.2.0.0)                                                                                       
==6841==    by 0x54E92B6: start_thread (in /lib64/libpthread-2.10.1.so)                         
==6841==    by 0x59D28CC: clone (in /lib64/libc-2.10.1.so)                                      
==6841==                                                                                        
==6841== Conditional jump or move depends on uninitialised value(s)                             
==6841==    at 0x6B2C8E9: CycleTimerHelper::Execute() (in /usr/local/lib64/libffado.so.2.0.0)   
==6841==    by 0x6B45B51: Util::PosixThread::ThreadHandler(void*) (in /usr/local/lib64/libffado.so.2.0.0)                                                                                       
==6841==    by 0x54E92B6: start_thread (in /lib64/libpthread-2.10.1.so)                         
==6841==    by 0x59D28CC: clone (in /lib64/libc-2.10.1.so)                                      
==6841==                                                                                        
==6841== Thread 8:                                                                              
==6841== Conditional jump or move depends on uninitialised value(s)                             
==6841==    at 0x6B31C23: IsoHandler::getPacket(unsigned char*, unsigned int*, unsigned char*, unsigned char*, int, unsigned int, unsigned int) (in /usr/local/lib64/libffado.so.2.0.0)         
==6841==    by 0x6B324B2: IsoHandler::iso_transmit_handler(raw1394_handle*, unsigned char*, unsigned int*, unsigned char*, unsigned char*, int, unsigned int) (in /usr/local/lib64/libffado.so.2.0.0)                                                                                           
==6841==    by 0x75274E9: queue_xmit_packets (fw-iso.c:86)                                      
==6841==    by 0x75276F3: fw_iso_xmit_start (fw-iso.c:135)                                      
==6841==    by 0x6B31841: IsoHandler::enable(int) (in /usr/local/lib64/libffado.so.2.0.0)       
==6841==    by 0x6B3302F: IsoTask::updateShadowMapHelper() (in /usr/local/lib64/libffado.so.2.0.0)                                                                                              
==6841==    by 0x6B3342E: IsoTask::Execute() (in /usr/local/lib64/libffado.so.2.0.0)            
==6841==    by 0x6B45B51: Util::PosixThread::ThreadHandler(void*) (in /usr/local/lib64/libffado.so.2.0.0)                                                                                       
==6841==    by 0x54E92B6: start_thread (in /lib64/libpthread-2.10.1.so)                         
==6841==    by 0x59D28CC: clone (in /lib64/libc-2.10.1.so)                                      
==6841==                                                                                        
==6841== Thread 3:                                                                              
==6841== Syscall param write(buf) points to uninitialised byte(s)                               
==6841==    at 0x54EFBFB: ??? (in /lib64/libpthread-2.10.1.so)                                  
==6841==    by 0x4E3AB17: jack_client_create (in /usr/lib64/libjackserver.so.0.0.28)            
==6841==    by 0x4E393FC: ??? (in /usr/lib64/libjackserver.so.0.0.28)                           
==6841==    by 0x54E92B6: start_thread (in /lib64/libpthread-2.10.1.so)                         
==6841==    by 0x59D28CC: clone (in /lib64/libc-2.10.1.so)                                      
==6841==  Address 0x6859fc5 is on thread 3's stack                                              
==6841==                                                                                        
==6841== Syscall param write(buf) points to uninitialised byte(s)                               
==6841==    at 0x54EFBFB: ??? (in /lib64/libpthread-2.10.1.so)                                  
==6841==    by 0x4E3304A: ??? (in /usr/lib64/libjackserver.so.0.0.28)                           
==6841==    by 0x4E36FCB: jack_sort_graph (in /usr/lib64/libjackserver.so.0.0.28)               
==6841==    by 0x4E399BE: jack_client_activate (in /usr/lib64/libjackserver.so.0.0.28)          
==6841==    by 0x4E37F1B: ??? (in /usr/lib64/libjackserver.so.0.0.28)                           
==6841==    by 0x4E38D94: ??? (in /usr/lib64/libjackserver.so.0.0.28)                           
==6841==    by 0x4E392C4: ??? (in /usr/lib64/libjackserver.so.0.0.28)                           
==6841==    by 0x54E92B6: start_thread (in /lib64/libpthread-2.10.1.so)                         
==6841==    by 0x59D28CC: clone (in /lib64/libc-2.10.1.so)                                      
==6841==  Address 0x68599c8 is on thread 3's stack                                              
==6841==                                                                                        
==6841== Syscall param write(buf) points to uninitialised byte(s)                               
==6841==    at 0x54EFBFB: ??? (in /lib64/libpthread-2.10.1.so)                                  
==6841==    by 0x4E3304A: ??? (in /usr/lib64/libjackserver.so.0.0.28)                           
==6841==    by 0x4E33B59: ??? (in /usr/lib64/libjackserver.so.0.0.28)                           
==6841==    by 0x4E3846E: ??? (in /usr/lib64/libjackserver.so.0.0.28)                           
==6841==    by 0x4E38D94: ??? (in /usr/lib64/libjackserver.so.0.0.28)                           
==6841==    by 0x4E392C4: ??? (in /usr/lib64/libjackserver.so.0.0.28)                           
==6841==    by 0x54E92B6: start_thread (in /lib64/libpthread-2.10.1.so)                         
==6841==    by 0x59D28CC: clone (in /lib64/libc-2.10.1.so)                                      
==6841==  Address 0x6859a08 is on thread 3's stack                                              
==6841==                                                                                        
==6841== Syscall param write(buf) points to uninitialised byte(s)                               
==6841==    at 0x54EFBFB: ??? (in /lib64/libpthread-2.10.1.so)                                  
==6841==    by 0x4E3304A: ??? (in /usr/lib64/libjackserver.so.0.0.28)                           
==6841==    by 0x4E36FCB: jack_sort_graph (in /usr/lib64/libjackserver.so.0.0.28)               
==6841==    by 0x4E384C5: ??? (in /usr/lib64/libjackserver.so.0.0.28)                           
==6841==    by 0x4E38D94: ??? (in /usr/lib64/libjackserver.so.0.0.28)                           
==6841==    by 0x4E392C4: ??? (in /usr/lib64/libjackserver.so.0.0.28)                           
==6841==    by 0x54E92B6: start_thread (in /lib64/libpthread-2.10.1.so)                         
==6841==    by 0x59D28CC: clone (in /lib64/libc-2.10.1.so)                                      
==6841==  Address 0x68599e8 is on thread 3's stack                                              
==6841==                                                                                        
==6841== Thread 18:                                                                             
==6841== Syscall param write(buf) points to uninitialised byte(s)                               
==6841==    at 0x54EFBFB: ??? (in /lib64/libpthread-2.10.1.so)                                  
==6841==    by 0x4E3304A: ??? (in /usr/lib64/libjackserver.so.0.0.28)                           
==6841==    by 0x4E33A8D: ??? (in /usr/lib64/libjackserver.so.0.0.28)                           
==6841==    by 0x4E33AF8: ??? (in /usr/lib64/libjackserver.so.0.0.28)                           
==6841==    by 0x685EFC5: ??? (in /usr/lib64/jack/jack_firewire.so)                             
==6841==    by 0x4E3FC30: ??? (in /usr/lib64/libjackserver.so.0.0.28)                           
==6841==    by 0x54E92B6: start_thread (in /lib64/libpthread-2.10.1.so)                         
==6841==    by 0x59D28CC: clone (in /lib64/libc-2.10.1.so)                                      
==6841==  Address 0x4204064 is on thread 18's stack                                             
==6841==                                                                                        
==6841== Thread 3:                                                                              
==6841== Syscall param write(buf) points to uninitialised byte(s)                               
==6841==    at 0x54EFBFB: ??? (in /lib64/libpthread-2.10.1.so)
==6841==    by 0x4E3304A: ??? (in /usr/lib64/libjackserver.so.0.0.28)
==6841==    by 0x4E33B59: ??? (in /usr/lib64/libjackserver.so.0.0.28)
==6841==    by 0x4E372F8: ??? (in /usr/lib64/libjackserver.so.0.0.28)
==6841==    by 0x4E377F5: jack_port_clear_connections (in /usr/lib64/libjackserver.so.0.0.28)
==6841==    by 0x4E3A812: jack_client_deactivate (in /usr/lib64/libjackserver.so.0.0.28)
==6841==    by 0x4E37C4B: ??? (in /usr/lib64/libjackserver.so.0.0.28)
==6841==    by 0x4E38D94: ??? (in /usr/lib64/libjackserver.so.0.0.28)
==6841==    by 0x4E392C4: ??? (in /usr/lib64/libjackserver.so.0.0.28)
==6841==    by 0x54E92B6: start_thread (in /lib64/libpthread-2.10.1.so)
==6841==    by 0x59D28CC: clone (in /lib64/libc-2.10.1.so)
==6841==  Address 0x6859958 is on thread 3's stack
==6841==
==6841== Syscall param write(buf) points to uninitialised byte(s)
==6841==    at 0x54EFBFB: ??? (in /lib64/libpthread-2.10.1.so)
==6841==    by 0x4E3304A: ??? (in /usr/lib64/libjackserver.so.0.0.28)
==6841==    by 0x4E36FCB: jack_sort_graph (in /usr/lib64/libjackserver.so.0.0.28)
==6841==    by 0x4E3751B: ??? (in /usr/lib64/libjackserver.so.0.0.28)
==6841==    by 0x4E377F5: jack_port_clear_connections (in /usr/lib64/libjackserver.so.0.0.28)
==6841==    by 0x4E3A812: jack_client_deactivate (in /usr/lib64/libjackserver.so.0.0.28)
==6841==    by 0x4E37C4B: ??? (in /usr/lib64/libjackserver.so.0.0.28)
==6841==    by 0x4E38D94: ??? (in /usr/lib64/libjackserver.so.0.0.28)
==6841==    by 0x4E392C4: ??? (in /usr/lib64/libjackserver.so.0.0.28)
==6841==    by 0x54E92B6: start_thread (in /lib64/libpthread-2.10.1.so)
==6841==    by 0x59D28CC: clone (in /lib64/libc-2.10.1.so)
==6841==  Address 0x6859938 is on thread 3's stack
==6841==
^Cjack main caught signal 2
no message buffer overruns
==6841==
==6841== HEAP SUMMARY:
==6841==     in use at exit: 170,481 bytes in 1,963 blocks
==6841==   total heap usage: 257,563 allocs, 255,600 frees, 64,646,691 bytes allocated
==6841==
==6841== LEAK SUMMARY:
==6841==    definitely lost: 12,848 bytes in 122 blocks
==6841==    indirectly lost: 78,637 bytes in 1,819 blocks
==6841==      possibly lost: 0 bytes in 0 blocks
==6841==    still reachable: 78,996 bytes in 22 blocks
==6841==         suppressed: 0 bytes in 0 blocks
==6841== Rerun with --leak-check=full to see details of leaked memory
==6841==
==6841== For counts of detected and suppressed errors, rerun with: -v
==6841== Use --track-origins=yes to see where uninitialised values come from
==6841== ERROR SUMMARY: 148 errors from 12 contexts (suppressed: 117 from 9)
$

--------------060705010308040107050502--



