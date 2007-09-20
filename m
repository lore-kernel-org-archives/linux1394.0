Message-ID: <46F21D08.1060804@s5r6.in-berlin.de>
Date: Thu, 20 Sep 2007 09:11:04 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [libdc1394-devel] Receiving 2 packets per iso cycle from a	single
	device
References: <1190083330.5202.37.camel@spiff>	<46F06526.2020703@s5r6.in-berlin.de>
	<1190252196.5203.12.camel@spiff>
	<1190254282.14880.6.camel@pisces.mit.edu>
In-Reply-To: <1190254282.14880.6.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Damien Douxchamps <ddouxcha@is.naist.jp>
Cc: David Moore <dcm@MIT.EDU>, linux 1394 development list <linux1394-devel@lists.sourceforge.net>, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

David Moore wrote:
> On Thu, 2007-09-20 at 10:36 +0900, Damien Douxchamps wrote:
>>>> I am testing an IIDC camera (Grasshopper from Point Grey) that can send
>>>> 2 packets per cycle in isochronous mode.
>>> To the same channel or to different ones?
>> Yes, it's on the same channel. According to Point Grey this is within
>> IEEE1394 specs, but I don't have a clue...
>>
> 
> The OHCI 1394 specification doesn't seem to like the idea of it.  This
> is the first sentence of section 10.4.2 from the specs
> (http://download.intel.com/technology/1394/download/ohci_11.pdf).
> 
> "Each isochronous receive DMA context can receive one packet per cycle
> from one isochronous data channel."

IEEE 1394 clause 6.2.4.13 (Primary packet components --- Channel):
"A channel field value shall not be repeated within a single isochronous
cycle."

It's clearly outside the spec.  Maybe Point Grey can point you to
controllers which accept this non-compliant behavior and can tell you
how drivers need to be modified.
-- 
Stefan Richter
-=====-=-=== =--= =-=--
http://arcgraph.de/sr/



