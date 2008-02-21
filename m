Message-ID: <47BD39AD.5070909@s5r6.in-berlin.de>
Date: Thu, 21 Feb 2008 09:43:25 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Image interleave with juju stack and 2 cameras
References: <47BB0F99.3080101@control.lth.se>	<1203446333.28871.8.camel@aries.csail.mit.edu>	<47BC48A1.2010105@control.lth.se>
	<47BC51C9.6000102@control.lth.se>	<1203524791.21593.31.camel@pisces.mit.edu>	<47BC5753.9000306@control.lth.se>	<1203528165.21593.47.camel@pisces.mit.edu>	<47BC6E15.9000001@control.lth.se>
	<1203532268.8650.7.camel@aries.csail.mit.edu>
	<47BC79EE.50907@s5r6.in-berlin.de>
	<47BD33B9.2000502@control.lth.se>
In-Reply-To: <47BD33B9.2000502@control.lth.se>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Anders Blomdell <anders.blomdell@control.lth.se>
Cc: David Moore <dcm@MIT.EDU>, linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Anders Blomdell wrote:
> Stefan Richter wrote:
>> Which 
>> node is responsible for these tasks is not specified in IEEE 1394 but 
>> should be specified in higher-level protocol specifications.
> Does this mean:
>   1. There are (possibly different) specifications that IEEE 1394 devices
>      adhere to.
>   2. Each system may implement and enforce their own policies.

Not in the sense that everybody does like he sees fit.  But in the sense
that there is a layering of specifications:
IEEE 1212 -> IEEE 1394 -> {IIDC, the AV/C family, SBP-2, RFC 2734, ...}

To my knowledge, IIDC states that the "camera controller" (an
application-layer program on one of the nodes; in practice an
application program with libraries such as libdc1394) is responsible to
allocate isochronous resources.

> where can I find the full specs?

The procedure is, as mentioned, specified in IEEE 1394-1995 and enhanced
in IEEE 1394a-2000.  The roles on the bus are further specified by IIDC.

wiki.linux1394.org has a collection of links to where to get specs.

> One question related to step 7:
> 
>   "If re-allocation fails, the streaming must be stopped immediately."
> 
>   How does one know which device is responsible for streaming on that channel,
>   and can streaming on any IEEE 1394 device be stopped in a generic way?

In IIDC land, the "camera controller" has the knowledge and the means to
control the streaming accordingly.

> How should information of who is responsible for deallocation be distributed in
> the system (if I have understood David correctly, process does not even need to
> be in the same host)? My naïve suggestion is to require the allocating process
> to keep the filehandle open as long as allocations are needed, but there is
> obviously some arguments against

In case of IIDC, you most certainly won't spread the "camera controller"
role over more than one process.  The functions that are meant to go
into the kernel have to be able to accommodate the general case though.

On the other hand, the kernel doesn't have to care how a split of
allocator and deallocator across processes or even across nodes is
organized in detail.  It only has to provide the mechanisms to allocate,
reallocate, and deallocate resources and some optional automatisms for
common cases.

> <SIGH> I'm beginning to feel that my questions are begginning to costs as much
> time for you as implementing the stuff.

I take the "you" as a very general one...  Anyway, it is always good to
have some Q & A sessions to begin to understand the requirements before
hacking something together.
-- 
Stefan Richter
-=====-==--- --=- =-=-=
http://arcgraph.de/sr/



