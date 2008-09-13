Date: Sat, 13 Sep 2008 22:06:30 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 3/3] firewire: Consolidate packet-per-buffer payloads
In-Reply-To: <tkrat.2eedbb9259a61414@s5r6.in-berlin.de>
Message-ID: <tkrat.aa8558dbdb641280@s5r6.in-berlin.de>
References: <1219726887.9741.32.camel@pisces.mit.edu> 
	<48CB7A60.3080506@s5r6.in-berlin.de>
	<1221325864.3323.3.camel@pisces.mit.edu>
	<tkrat.2eedbb9259a61414@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

> David Moore wrote:
>> Okay -- could you run that through gdb and get a backtrace?

Starting program: /usr/bin/dvgrab
[Thread debugging using libthread_db enabled]
[New Thread 0xb7bb76d0 (LWP 29400)]
Found AV/C device with GUID 0x008088030960484b
[New Thread 0xb1210b90 (LWP 29403)]
[New Thread 0xb096eb90 (LWP 29404)]

Program received signal SIGSEGV, Segmentation fault.
[Switching to Thread 0xb096eb90 (LWP 29404)]
0xb7c24e7c in memcpy () from /lib/libc.so.6
(gdb) bt
#0  0xb7c24e7c in memcpy () from /lib/libc.so.6
#1  0xb7f09559 in dv_fb_recv (
    data=0xb0977a08 "K?4c????\224W[\017??\201]jA????h\207Q??\210L?\\\005\030\t)?\201???\213V?", len=480, dropped=0, callback_data=0xb0977a08) at dv.c:317
#2  0xb7f0997c in dv_recv_handler (handle=0xacb7d68,
    data=0xb0977a00 "?|\021?\236\021?*K?4c????\224W[\017??\201]jA????h\207Q??\210L?\\\005\030\t)?\201???\213V?", len=488, channel=63 '?', tag=1 '\001', sy=0 '\0',
    cycle=60035, dropped=0) at dv.c:220
#3  0xb7f19fdb in handle_iso_event () from /usr/local/lib/libraw1394.so.11
#4  0xb7f192c9 in fw_loop_iterate () from /usr/local/lib/libraw1394.so.11
#5  0xb7f16c87 in raw1394_loop_iterate () from /usr/local/lib/libraw1394.so.11
#6  0x0806a104 in iec61883Reader::Thread ()
#7  0xb7e3b024 in start_thread () from /lib/libpthread.so.0
#8  0xb7c75f4e in clone () from /lib/libc.so.6

-- 
Stefan Richter
-=====-==--- =--= -==-=
http://arcgraph.de/sr/




