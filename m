Date: Sat, 13 Sep 2008 22:36:48 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 3/3] firewire: Consolidate packet-per-buffer payloads
In-Reply-To: <tkrat.869584b47f421848@s5r6.in-berlin.de>
Message-ID: <tkrat.167228593b86baa6@s5r6.in-berlin.de>
References: <1219726887.9741.32.camel@pisces.mit.edu> 
	<48CB7A60.3080506@s5r6.in-berlin.de>
	<1221325864.3323.3.camel@pisces.mit.edu>
	<tkrat.2eedbb9259a61414@s5r6.in-berlin.de>
	<tkrat.aa8558dbdb641280@s5r6.in-berlin.de>
	<tkrat.81c97066dee7ef39@s5r6.in-berlin.de>
	<tkrat.869584b47f421848@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

On 13 Sep, Stefan Richter wrote:
> In subsequent attempts, kino crashes too.
> [...]
>>> Leaving Editor
>>> Left Editor
>>> Starting Capture
>>> AV/C Enabled
>>>> Using iec61883 capture
> [New Thread 0xb4cffb90 (LWP 30278)]
> [New Thread 0xb44feb90 (LWP 30279)]
> [New Thread 0xb3cfdb90 (LWP 30280)]
> rom1394_0 warning: read failed: 0x0000fffff000041c
> 
> Program received signal SIGSEGV, Segmentation fault.
> [Switching to Thread 0xb44feb90 (LWP 30279)]
> 0xb44fe177 in ?? ()
> (gdb) bt
> #0  0xb44fe177 in ?? ()
> #1  0xb73fe1ea in default_tag_handler () from /usr/local/lib/libraw1394.so.11
> #2  0xb73ffd06 in handle_device_event () from /usr/local/lib/libraw1394.so.11
> #3  0xb74002c9 in fw_loop_iterate () from /usr/local/lib/libraw1394.so.11
> #4  0xb74003a2 in send_request_sync () from /usr/local/lib/libraw1394.so.11
> #5  0x0000ffff in ?? ()
> #6  0x00000004 in ?? ()
> Backtrace stopped: previous frame inner to this frame (corrupt stack?)

This crash is unrelated to iso reception.  It somehow always happens if
I run kino inside gdb.  Here is a crash in iso reception if run without
gdb:

[...]
>> Left Editor
>> Starting Capture
>> AV/C Enabled
>>> Using iec61883 capture
>>> iec61883Reader::StartThread on port 0

Kino experienced a segmentation fault.
Dumping stack from the offending thread

Obtained 9 stack frames.
kino [0x8077a52]
[0xffffe400]
/usr/lib/libiec61883.so.0 [0xb7ea197c]
/usr/local/lib/libraw1394.so.11 [0xb6a95fdb]
/usr/local/lib/libraw1394.so.11(fw_loop_iterate+0x89) [0xb6a952c9]
/usr/local/lib/libraw1394.so.11(raw1394_loop_iterate+0x27) [0xb6a92c87]
kino(_ZN14iec61883Reader6ThreadEv+0x9e) [0x80ac994]
/lib/libpthread.so.0 [0xb6aa9024]
/lib/libc.so.6(clone+0x5e) [0xb68eaf4e]

Done dumping - exiting.
-- 
Stefan Richter
-=====-==--- =--= -==-=
http://arcgraph.de/sr/




