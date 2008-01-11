Message-ID: <4787C0E8.1030602@s5r6.in-berlin.de>
Date: Fri, 11 Jan 2008 20:18:00 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: v4 Dynamically allocate buffers for
	DMA descriptors
References: <1199658102.30959.10.camel@pisces.mit.edu>
	<59ad55d30801100725k44014236m2469e94d5aae3cf7@mail.gmail.com>
In-Reply-To: <59ad55d30801100725k44014236m2469e94d5aae3cf7@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@mit.edu>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> On Jan 6, 2008 5:21 PM, David Moore <dcm@mit.edu> wrote:
>> This is the fourth version of my patch that replaces a fixed-length
>> buffer for DMA descriptors with a dynamically allocated linked-list of
>> buffers.
...
> Very nice - the only thing I can think of is a stupid
> stylistic nit: I typically have a blank line before the final return
> statement in a function :)
> 
> Thanks again, David.
> 
> Signed-off-by: Kristian Høgsberg <krh@redhat.com>
> 
>> Signed-off-by: David Moore <dcm@acm.org>

Tested it now on another machine with lockdep enabled.  I get basically
the same traceback which Jarod reported.  But so far I have no reason to
suspect the fault in the patched fw-ohci.  As mentioned, the traceback
has also been reported against an earlier incarnation of fw-ohci,
although I don't know which exact code it was built from.

David, are you OK with me committing this with the following changes:
  - Add part of the original patch description of your v1 posting,
  - insert a blink line the return lines like Kristian would do,
  - and...

>> +struct descriptor_buffer {
>> +       struct list_head list;
>> +       dma_addr_t buffer_bus;
>> +       size_t buffer_size;
>> +       size_t used;
>> +       struct descriptor buffer[0] __attribute__((aligned(16)));
>> +};

...remove the __attribute__ here because struct descriptor is already
defined to be aligned that way.  (I will reply in a minute with the
modified patch for your confirmation.)
-- 
Stefan Richter
-=====-==--- ---= -=-==
http://arcgraph.de/sr/



