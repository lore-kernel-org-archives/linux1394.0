Message-ID: <3F3C8E2F.E7F72CDF@mpifr-bonn.mpg.de>
From: Edmund =?iso-8859-1?Q?Nu=DFbaum?= <en@mpifr-bonn.mpg.de>
MIME-Version: 1.0
Subject: Plug Control Register
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug 15 00:52:14 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,
I need some advice how to handle PCRs. There is IEC61883-1, 
but I can't get access to it (without paying 86$). And I'm 
not sure, if it would give me all the information I need 
to check out, if the PCR thing is fine for my application.

We have an astronomical camera producing data. Further 
there is a standalone FireWire board fetching this data. 
Via PC and the bus I have access to the boards link layer
chip. A control program allocates an isoc channel and
some bandwidth. Using this values the registers of the
link layer chip are set and the board broadcasts the 
camera data. This procedure is repeated at busresets 
and works fine so far.

Any listeners should not know about the details of the 
sending standalone board. They check out which isoc 
channels are allocated, test them for data and try to 
find the camera header in one of the data streams (we are 
not using CIP-headers). This search for the right channel 
takes some time and lasts only until next busreset. 

Now I have heared about PCR and CMP. Even if we do not
use CIP-format, this could help listeners to find the
right channel. 

But how is it done? What are the contents of the 
input/output-master-plug-reg and input/output-plug-regs
Are the PCRs hosted in every node or only in the bus 
manager node? I mean, to get/set information do I need
to scan all nodes or just contact the bus manager?

Any tip will help me. Thanks in advance.

eddy
-- 
Edmund Nussbaum
Max-Planck-Institut fuer Radioastronomie
mailto:en@mpifr-bonn.mpg.de



