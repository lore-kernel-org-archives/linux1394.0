Subject: Re: Plug Control Register
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <3F3C8E2F.E7F72CDF@mpifr-bonn.mpg.de>
References: <3F3C8E2F.E7F72CDF@mpifr-bonn.mpg.de>
Message-Id: <1060972129.26079.11.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug 15 12:00:04 2003
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Edmund =?ISO-8859-1?Q?Nu=DFbaum?= <en@mpifr-bonn.mpg.de>
Cc: linux1394-devel@lists.sourceforge.net

Checkout http://sf.net/projects/libavc1394/ CVS (only CVS). It contains
a new lib called libplug1394, which implements PCR access as well as
register hosting. There is some example code in libavc1394 as well as
ddr1394 in the linux1394.org Subversion. MPR/PCRs are located on every
node which implements it ;-). In other words, it is not specific to an
IRM or bus manager. No, you do not need to contact every node nor the
bus manager. You only contact the nodes you are interested in
establishing a non-broadcast connection. You also should contact the IRM
(Isochronous Resource Manager) to allocate the channel and bandwidth on
the bus. http://dv1394d.sf.net/ is my best attempt so far at Connection
Management Procedures (yes, I own the specs). I removed bandwidth
allocation because I did not find enough concensus on the CMP rules
between implementations across my devices. Therefore the bandwidth will
be empty very quickly causing allocations to fail when they were
expected to pass.

On Fri, 2003-08-15 at 03:39, Edmund Nußbaum wrote:
> Hi,
> I need some advice how to handle PCRs. There is IEC61883-1, 
> but I can't get access to it (without paying 86$). And I'm 
> not sure, if it would give me all the information I need 
> to check out, if the PCR thing is fine for my application.
> 
> We have an astronomical camera producing data. Further 
> there is a standalone FireWire board fetching this data. 
> Via PC and the bus I have access to the boards link layer
> chip. A control program allocates an isoc channel and
> some bandwidth. Using this values the registers of the
> link layer chip are set and the board broadcasts the 
> camera data. This procedure is repeated at busresets 
> and works fine so far.
> 
> Any listeners should not know about the details of the 
> sending standalone board. They check out which isoc 
> channels are allocated, test them for data and try to 
> find the camera header in one of the data streams (we are 
> not using CIP-headers). This search for the right channel 
> takes some time and lasts only until next busreset. 
> 
> Now I have heared about PCR and CMP. Even if we do not
> use CIP-format, this could help listeners to find the
> right channel. 
> 
> But how is it done? What are the contents of the 
> input/output-master-plug-reg and input/output-plug-regs
> Are the PCRs hosted in every node or only in the bus 
> manager node? I mean, to get/set information do I need
> to scan all nodes or just contact the bus manager?
> 
> Any tip will help me. Thanks in advance.
> 
> eddy




