Message-ID: <4853E995.1070200@s5r6.in-berlin.de>
Date: Sat, 14 Jun 2008 17:53:57 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2/2] ieee1394: Kconfig menu touch-up
References: <tkrat.e8d86d7d304b0005@s5r6.in-berlin.de>	<tkrat.57b015762839f264@s5r6.in-berlin.de>
	<20080614150153.6186.qmail@stuge.se>
In-Reply-To: <20080614150153.6186.qmail@stuge.se>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Peter Stuge wrote:
> On Sat, Jun 14, 2008 at 02:25:36PM +0200, Stefan Richter wrote:
>>   -------------------- IEEE 1394 (FireWire) support --------------------
>>   *** Enable only one of the two stacks, unless you know what you are doing ***
>>   New FireWire stack, EXPERIMENTAL
>>     OHCI-1394 controllers
>>     Storage devices (SBP-2 protocol)
>>   Old FireWire stack
> ..
>>     raw1394 userspace interface
> 
> Should there be mention that libraw1394 always works with juju?

Currently there is only this in the help to the "New FireWire stack, 
EXPERIMENTAL" prompt:
   - the claim that it functionally replaces raw1394,
   - the pointer to the migration document at the wiki.

A problem is that libraw1394 does _not_ work with juju out of the box, 
unless the user has a distribution which already supports it, i.e. 
Fedora, or Gentoo (with the need to set a use flag).  So, the current 
status of raw1394 vs. firewire-core can hardly be captured in a single 
sentence.

What we will definitely do is document libraw1394 v2 (or however the 
dual-stack capable release will be called) as a requirement of the new 
FireWire stack --- as soon as this library update will be available as a 
released version.
-- 
Stefan Richter
-=====-==--- -==- -===-
http://arcgraph.de/sr/



