Message-ID: <493EF36B.1080707@joow.be>
Date: Tue, 09 Dec 2008 23:38:35 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [FFADO-devel] [FFADO] #78: Port FFADO to the new firewire stack
References: <058.5e0cf4f05fc4fd0f2e098112d386177c@ffado.org>	<067.1c5bf2b60117af7402e193cf633b4d7c@ffado.org>
	<493EC791.6070104@s5r6.in-berlin.de>
In-Reply-To: <493EC791.6070104@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, ffadotrac@ffado.org, ffado-devel@lists.sf.net

Stefan Richter wrote:
> FFADO wrote:
>> Comment (by adi):
> ...
>>  I wonder why
>>  "setSplitTimeoutUsecs" and "getSplitTimeoutUsecs" both fail. To quote the
>>  log around line 53:
>>
>>  {{{
>>  158771118453: Debug (ieee1394service.cpp)[ 937] getSplitTimeoutUsecs:
>>  reading SPLIT_TIMEOUT on node 0x1...
>>  158771118525: Debug (ieee1394service.cpp)[ 541] readNoLock: raw1394_read
>>  failed: node 0xFFC1, addr = 0x0000FFFFF0000018, length = 1
>>  158771118556: Debug (ieee1394service.cpp)[ 941] getSplitTimeoutUsecs: read
>>  of CSR_SPLIT_TIMEOUT_HI failed
>>  }}}
>>
>>  Can't see why this fails on the new stack. (I've attached oldstack.gz for
>>  comparison, same read, same address, but working)
> 
> If FFC1 is the local node, then the cause is the firewire-core driver's
> fw-transaction.c::handle_registers().  It does not yet implement
> CSR_SPLIT_TIMEOUT, not even as a read-only register.  This is an item in
> "Finish the transaction layer" at
> http://ieee1394.wiki.kernel.org/index.php/To_Do#firewire-core .
> 
> Compare drivers/ieee1394/csr.c::read_regs() and write_regs() which
> handle accesses to the local node's CSR_SPLIT_TIMEOUT in the old stack.
> Furthermore, drivers/ieee1394/ieee1394_core.c::abort_timedouts() uses
> the split transaction timeout when checking for expired requests.
> 
> More context from the FFADO log, for linux1394-devel:
> 
>> 158771118223: Debug (Configuration.cpp)[ 285] getSetting:   temporary has no setting ieee1394.min_split_timeout_usecs
>> 158771118336: Debug (Configuration.cpp)[ 285] getSetting:   /usr/local/share/libffado/configuration has no setting ieee1394.min_split_timeout_usecs
>> 158771118364: Debug (Configuration.cpp)[ 246] getValueForSetting: path 'ieee1394.min_split_timeout_usecs' not found
>> 158771118388: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0xc34490) lock
>> 158771118419: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0xc34490) unlock
>> 158771118436: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0xc34490) lock
>> 158771118453: Debug (ieee1394service.cpp)[ 937] getSplitTimeoutUsecs: reading SPLIT_TIMEOUT on node 0x1...
>> 158771118525: Debug (ieee1394service.cpp)[ 541] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000018, length = 1
>> 158771118556: Debug (ieee1394service.cpp)[ 941] getSplitTimeoutUsecs: read of CSR_SPLIT_TIMEOUT_HI failed
>> 158771118572: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0xc34490) unlock
>> 158771118589: Debug (ieee1394service.cpp)[ 345] initialize: Minimum SPLIT_TIMEOUT: 1000000. Current: 0
>> 158771118606: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0xc34490) lock
>> 158771118631: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0xc34490) unlock
>> 158771118648: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0xc34490) lock
>> 158771118664: Debug (ieee1394service.cpp)[ 909] setSplitTimeoutUsecs: setting SPLIT_TIMEOUT on node 0x1 to 1000124usecs...
>> 158771118684: Debug (ieee1394service.cpp)[ 587] writeNoLock: write: node 0xFFC1, addr = 0x0000FFFFF0000018, length = 1
>>     0: 01000000 
>> 158771118759: Debug (ieee1394service.cpp)[ 919] setSplitTimeoutUsecs: write of CSR_SPLIT_TIMEOUT_HI failed
>> 158771118783: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0xc34490) unlock
>> 158771118799: [31mWarning (ieee1394service.cpp)[ 348] initialize: Could not set SPLIT_TIMEOUT to min requested (1000000)
>> [0m158771118816: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0xc34490) lock
>> 158771118832: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0xc34490) unlock
>> 158771118849: Debug (PosixMutex.cpp)[  94] Lock: (SRCVHND, 0xc34490) lock
>> 158771118871: Debug (ieee1394service.cpp)[ 937] getSplitTimeoutUsecs: reading SPLIT_TIMEOUT on node 0x1...
>> 158771118901: Debug (ieee1394service.cpp)[ 541] readNoLock: raw1394_read failed: node 0xFFC1, addr = 0x0000FFFFF0000018, length = 1
>> 158771118924: Debug (ieee1394service.cpp)[ 941] getSplitTimeoutUsecs: read of CSR_SPLIT_TIMEOUT_HI failed
>> 158771118939: Debug (PosixMutex.cpp)[ 180] Unlock: (SRCVHND, 0xc34490) unlock
>> 158771118955: [31mWarning (ieee1394service.cpp)[ 352] initialize: Set SPLIT_TIMEOUT to min requested (1000000) did not succeed
> 
> So, FFADO tries to set a SPLIT_TIMEOUT of 1000000, or a different value
> if configured by the user somewhere.
> 
> Is this microseconds, i.e. 1000ms?  Juju has the standard minimum 100ms
> SPLIT_TIMEOUT hardwired at the moment.
> 
> Do you need more for some audio devices?
> 
> I remember someone mentioning that certain IIDC cameras respond to some
> requests (which cause device reconfiguration) only long after the split
> transaction timeout, causing the FireWire drivers to take it as a failed
> request and as an unsolicited response.
This is exactly what happens with quite a lot of audio devices too, i.e. 
  most bebob based devices. Without this workaround these devices cause 
issues, especially when under high load.

Greets,

Pieter



