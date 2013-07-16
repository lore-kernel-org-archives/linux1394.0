Date: Tue, 16 Jul 2013 15:30:24 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [Bug 60171] firewire camera - DMA ring buffer being read/played
	twice in YUV422 mode
Message-ID: <20130716153024.65ac1880@stein>
In-Reply-To: <20130627002614.5ECBD11FA5F@bugzilla.kernel.org>
References: <bug-60171-52301@https.bugzilla.kernel.org/>
	<20130627002614.5ECBD11FA5F@bugzilla.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stepan.salenikovich@gmail.com
Cc: bugzilla-daemon@bugzilla.kernel.org, linux1394-devel@lists.sourceforge.net

On Jun 27 bugzilla-daemon@bugzilla.kernel.org wrote:
> https://bugzilla.kernel.org/show_bug.cgi?id=60171
> 
> --- Comment #3 from Stepan Salenikovich <stepan.salenikovich@gmail.com>  2013-06-27 00:26:14 ---
> Ok, so the regression seems to happen going from 3.3.8 to 3.4.1

Here is the shortlog of the OHCI driver changes from 3.3 to 3.4.
(There was no firewire change from 3.4 to 3.4.1.)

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

Similar to a currently discussed issue with very large video packets
(thread "libdc1394 and ladybug3" on libdc1394-devel and linux1394-devel,
http://marc.info/?t=137179575200003), it seems to me that "firewire:
prevent dropping of completed iso packet header data" is the most likely
commit that could be involved in this regression.  But I could be wrong;
at least I don't quite see the precise trouble spot.  Not sure what to do
next.

(Stepan, I think it works better if you reply by mail with reply-to-all
rather than via the bugzilla webform.  That way it is easier to Cc more
people.)
-- 
Stefan Richter
-=====-===-= -=== =----
http://arcgraph.de/sr/



