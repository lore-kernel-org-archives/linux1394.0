Message-ID: <43E5D599.5040503@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC 4/4] firewire: add mem1394
References: <1138919238.3621.12.camel@localhost> <1138920185.3621.24.camel@localhost> <20060205004327.78926498.akpm@osdl.org> <C815B7F7-75F9-404A-9358-FD6E3E08699A@mac.com>
In-Reply-To: <C815B7F7-75F9-404A-9358-FD6E3E08699A@mac.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  5 02:42:05 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kyle Moffett <mrmacman_g4@mac.com>
Cc: Andrew Morton <akpm@osdl.org>, Johannes Berg <johannes@sipsolutions.net>, linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net

Kyle Moffett wrote:
> On Feb 05, 2006, at 03:43, Andrew Morton wrote:
>> Johannes Berg <johannes@sipsolutions.net> wrote:
>>> +      Say Y here if you want support for the ieee1394 memory device.
>>> +      This is useful for debugging systems attached via firewire
>>> +      since it usually allows you to read from and write to their  
>>> memory,
>>> +      depending on the controller and machine setup.
>>
>> 1394 is evil.

Actually OHCI (1394 Open Host Controller Interface Specification) makes 
1394 evil. :-) 
http://developer.intel.com/technology/1394/download/ohci_11.htm
Figure 1-2 on page 9 shows addresses like they appear on the FireWire 
bus and whith wich mechanism an OHCI chip writes or reads them. The 
lowest address range is mapped 1:1 to host bus addresses and handled by 
the controller's physical response unit. This unit answers incoming read 
and write requests without software assistence; without triggering an 
interrupt.

>>  Does this mean that if a machine is completely dead- 
>> and-crashed, we can still suck all its memory out over 1394 with no  
>> cooperation from the dead machine's kernel?  If not, what  limitations 
>> are there?

Yes, we can read and write, whether a machine is still running or not. 
There is one limitation: The host's OS must allow it by programming the 
PhysicalRequestFilter registers. (OHCI 1.1 clause 5.14.2). OS's have 
been found to handle it differently.
http://lufgi4.informatik.rwth-aachen.de/presentations-pdfs/2.pdf (see 
pages 29 and 30).

The behaviour of Linux, as stated in that presentation, looks curious. I 
haven't tested it myself yet but the asymmetry between read and write 
access is implausible. Two more notes: Linux' ohci1394 driver can be 
configured to disable physical DMA by a module load parameter. This has 
to be compensated in sbp2 (no other 1394 high-level driver is affected) 
by compilation with an according parameter, and at run time by the 
kernel copying all the data from and to SBP-2 targets. This is awkward 
and poorly documented but I plan to correct this RSN.

See also page 37 of the presentation where they show how ohci1394 
programs the physical DMA filters. The else clause is BTW bogus (we need 
to write to "clear" regsiters, not "set" registers), but this is only 
important if an IEEE 1394.1 bus bridge was present. (I don't know of any 
for now.) But speaking of it, I'll submit a patch to linux1394-devel 
after breakfast.

Back to 1394's evilness. Actually, the node whose memory is to be read 
does not necessarily have to be a PC. It could be any FireWire node, 
e.g. embedded device, which has some sort of memory and is mapping it to 
the FireWire address space in one way or another. The node's controller 
does not have to be an OHCI controller; however most other controllers 
don't come with the physical DMA feature.

> I think you snipped too much of the description.  This was after the  
> part you quoted:
> 
>> It differs from raw access (which allows the same usage) in that it  
>> provides devices nodes (usually called /dev/fwmem-<guid>) that can  be 
>> read and written with any tool, as opposed to specialised tools  
>> required for raw1394.
> 
> This seems to indicate that this is a _client_ for a IEEE1394 memory  
> device, as opposed to a server. 

Yes, mem1394 is just another interface besides raw1394 to make this 
FireWire feature accessible to applications. The difference to raw1394 
is that mem1394's interface looks like /dev/mem. Mem1394 is deployed at 
the debug terminal.

Important: Only remote nodes can be read or written this way AFAIU. 1394 
read/ write requests to the *local* node are handled by the ieee1394 
base driver only, i.e. they do not reach the FireWire controller. A 
program had to be there to respond to local requests.

> Perhaps the description should be clarified,

Certainly.

> but I don't see any security issues (the kernel does not  
> expose its own memory, it accesses the memory that another device is  
> exposing).

Well, mem1394 does indeed not expose local memory. OTOH, ohci1394 does 
so if running with the default options. Since sbp2 is the only 
beneficiary of physical DMA (besides obscure applications for which 
specialized kernels are acceptable), I am planning to try dynamic 
physical DMA filtering for sbp2, i.e. create a 3rd way to run ohci1394: 
Allow physical DMA to nodes which contain SBP-2 targets, disallow to all 
other nodes.
-- 
Stefan Richter
-=====-=-==- --=- --=-=
http://arcgraph.de/sr/



