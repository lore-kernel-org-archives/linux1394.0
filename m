Date: Sat, 13 Sep 2008 22:18:47 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 3/3] firewire: Consolidate packet-per-buffer payloads
In-Reply-To: <tkrat.81c97066dee7ef39@s5r6.in-berlin.de>
Message-ID: <tkrat.869584b47f421848@s5r6.in-berlin.de>
References: <1219726887.9741.32.camel@pisces.mit.edu> 
	<48CB7A60.3080506@s5r6.in-berlin.de>
	<1221325864.3323.3.camel@pisces.mit.edu>
	<tkrat.2eedbb9259a61414@s5r6.in-berlin.de>
	<tkrat.aa8558dbdb641280@s5r6.in-berlin.de>
	<tkrat.81c97066dee7ef39@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

On 13 Sep, Stefan Richter wrote:
> BTW, kino does not crash.  But its video preview in the capture tab
> shows only a tetris-like garbled image, and it captures no more than
> this one corrupt frame.

In subsequent attempts, kino crashes too.
[...]
>> Leaving Editor
>> Left Editor
>> Starting Capture
>> AV/C Enabled
>>> Using iec61883 capture
[New Thread 0xb4cffb90 (LWP 30278)]
[New Thread 0xb44feb90 (LWP 30279)]
[New Thread 0xb3cfdb90 (LWP 30280)]
rom1394_0 warning: read failed: 0x0000fffff000041c

Program received signal SIGSEGV, Segmentation fault.
[Switching to Thread 0xb44feb90 (LWP 30279)]
0xb44fe177 in ?? ()
(gdb) bt
#0  0xb44fe177 in ?? ()
#1  0xb73fe1ea in default_tag_handler () from /usr/local/lib/libraw1394.so.11
#2  0xb73ffd06 in handle_device_event () from /usr/local/lib/libraw1394.so.11
#3  0xb74002c9 in fw_loop_iterate () from /usr/local/lib/libraw1394.so.11
#4  0xb74003a2 in send_request_sync () from /usr/local/lib/libraw1394.so.11
#5  0x0000ffff in ?? ()
#6  0x00000004 in ?? ()
Backtrace stopped: previous frame inner to this frame (corrupt stack?)

-- 
Stefan Richter
-=====-==--- =--= -==-=
http://arcgraph.de/sr/




