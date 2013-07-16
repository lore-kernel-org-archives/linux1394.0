Date: Tue, 16 Jul 2013 15:16:44 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [libdc] Fwd: libdc1394 and ladybug3
Message-ID: <20130716151644.2989163c@stein>
In-Reply-To: <CAMpL_JE0iZ2ZfBEG45XPdzS=dgBsUF_ERxEYiJ111KX-W7LZxw@mail.gmail.com>
References: <CAMpL_JFUVFuMgkhgo2kjfRgUbM64F+Bd38jcpdNDPZaaiB0QFw@mail.gmail.com>
	<CAMpL_JGe85KEsJi7vSJLJN3-mTmU8u7SMZNMMEOtKzZHFqEu9w@mail.gmail.com>
	<20130615103958.38e6eaa5@stein>
	<CAMpL_JGkMZXAoZSPv8FJZV09tyD=2o+yd1Dq_xVsu_48+Sk-Gg@mail.gmail.com>
	<CAE7CMYqAyo2H9==H9D-cMxnhOW3Wdg2njwAVeu==vE9gssc4Fw@mail.gmail.com>
	<CAMpL_JGbQDaz01hvyYCzXfPZOjwAfVY+UBUty2gMhCVbtbXjyg@mail.gmail.com>
	<CAMpL_JFXoEY-pw7XDjBkTTM-RO6g80+P1SQUK6yXXHaoCCTACA@mail.gmail.com>
	<CAE7CMYqw74sKCpDAqFbB=NNCsXTArFcF0XJUN_hJqRhGuxLjMg@mail.gmail.com>
	<20130621082040.2ea765f7@stein> <20130621083053.638adc2b@stein>
	<CAMpL_JEBQO1FGWWTVY2PfCinaxRvfV8GH65CCn3MOkKDxoWvBA@mail.gmail.com>
	<CAMpL_JGDdSipAignOToOKNdzKD1kzT_GATTPUZqTke7ssREdXQ@mail.gmail.com>
	<CAMpL_JE2KKkVm+ECVwmBXUGO=BuiEvqJKbRxi6pDBA_xMshrfg@mail.gmail.com>
	<20130707092614.0476691d@stein>
	<CAMpL_JE0iZ2ZfBEG45XPdzS=dgBsUF_ERxEYiJ111KX-W7LZxw@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Josep Bosch <jep250@gmail.com>
Cc: David Moore <david.moore@gmail.com>, linux1394-devel@lists.sf.net, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

On Jul 08 Josep Bosch wrote:
> It works on 3.3 kernel, but no on 3.4.
> Do you need any more test?

Thank you very much for narrowing it down this far, and sorry for my rather
long response times.  Here is the shortlog of the OHCI driver changes
between these two kernel versions:

Clemens Ladisch (8):
      firewire: ohci: fix too-early completion of IR multichannel buffers
      firewire: ohci: copy_iso_headers(): make comment match the code
      firewire: ohci: remove unused excess_bytes field
      firewire: ohci: optimize control bit checks
      firewire: ohci: simplify iso header pointer arithmetic
      firewire: ohci: factor out iso completion flushing code
      firewire: prevent dropping of completed iso packet header data
      firewire: allow explicit flushing of iso packet completions

David Howells (1):
      Remove all #inclusions of asm/system.h

Stefan Richter (3):
      firewire: ohci: use dev_printk API
      firewire: tone down some diagnostic log messages
      firewire: ohci: move runtime debug facility out of #ifdef

Without having looked deeper into the source yet, my gut feeling is that
"prevent dropping of completed iso packet header data" is the most likely
commit at which the regression started.

Josep, do you know how to build kernels from source?  Or if not, could you
find out?  Perhaps a good approach would be to build 3.4 from source,
boot it, then apply the v3.3..v3.4 firewire patches in reverse one after
another --- each time recompiling the firewire modules and unload/ reload/
test them ---, so that the culprit is identified.  I could prepare a series
of patches for you and tell you how to apply them, if you feel you could do
this.  After arriving at the critical commit, we still need to figure out
how to fix it without regressing in some other way.

Or maybe Clemens could have a look and form an idea what could be the issue
here and what to do next.
-- 
Stefan Richter
-=====-===-= -=== =----
http://arcgraph.de/sr/

