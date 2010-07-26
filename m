Date: Mon, 26 Jul 2010 17:27:50 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: multichannel isochronous reception
In-Reply-To: <tkrat.bf87856caae845a6@s5r6.in-berlin.de>
Message-ID: <tkrat.f0b49951f7adf522@s5r6.in-berlin.de>
References: <4C4C1FE5.6060107@s5r6.in-berlin.de> <4C4D4433.3000604@ladisch.de>
	<tkrat.eacf53701807c008@s5r6.in-berlin.de>
	<tkrat.bf87856caae845a6@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

>>  /**
>> + * struct fw_cdev_event_iso_interrupt_mc - An iso buffer chunk was completed
>> + * @closure:	See &fw_cdev_event_common;
>> + *		set by %FW_CDEV_CREATE_ISO_CONTEXT ioctl
>> + * @type:	%FW_CDEV_EVENT_ISO_INTERRUPT_MULTICHANNEL
>> + * @tail:	Tail offset relative to the start of the mmap()'ed buffer

Or call it differently?  I only had rudimentary CS courses, hence am not
sure what the conventional terminology is.

 * @end_offset:  End of the data received so far, given as an offset
 *               relative to the start of the mmap()'ed buffer
...
 * When processing the data, stop before a packet that would cross the
 * @end_offset.

...
> Instead of a tail offset, it could also be a tail pointer.  But then it
> would have to be __u64 and would require an __u32 padding member between
> @type and @tail for 32/64 bit compatibility.
-- 
Stefan Richter
-=====-==-=- -=== ==-=-
http://arcgraph.de/sr/





