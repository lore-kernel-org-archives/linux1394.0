Message-ID: <531EF4D4.5020607@hurleysoftware.com>
Date: Tue, 11 Mar 2014 07:34:44 -0400
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: ohci: Fix config ROM overwrite race
References: "\"<d2b91d4000e7e3a8d8de01d1fa3e148c@gatzka.org>	<1392396745-4279-1-git-send-email-peter@hurleysoftware.com>"	<611df9cbfde2cc5ff37b75b306afb9ba@gatzka.org>"	<530369E3.1020408@hurleysoftware.com>	<2ec834ae1ccaff3ef93a32e5d59d93c0@gatzka.org>	<531E579C.6080506@hurleysoftware.com>
	<86e312110fc6c885e7139838bd874d5b@gatzka.org>
In-Reply-To: <86e312110fc6c885e7139838bd874d5b@gatzka.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan.gatzka@gmail.com
Cc: linux1394-devel@lists.sourceforge.net

On 03/11/2014 03:08 AM, Stephan Gatzka wrote:
>
>> Stephan,
>>
>> PCI write flushing shouldn't be necessary because the actual
>> ConfigROMmap
>> update takes place on the bus reset (and writes are flushed as a side
>> effect of the initiated reset), and thus is really orthogonal
>> to the ohci->lock (which is strictly a cpu construct).
>
> I don't agree. Write combining is a feature of a PCI/Host or PCI/PCI
> bridge and has nothing to do with OCHI (which is just a PCI device).

My point was that in the latest patch series I did not add extra flush_writes()
because they're unnecessary:  ohci_set_config_rom() initiates a bus reset
which will flush writes anyway because of the way the PHY is accessed.

And the write flush does not need to occur any sooner than the initiated bus
reset. For example,


CPU 0                                    |  CPU 1
                                          |
ohci_set_config_rom                      |  bus_reset_work
   ...                                    |    ...
   spin_lock                              |
   copy_config_rom                        |
   write ConfigROMmap                     |
   spin_unlock                            |
                                          |    spin_lock
                                          |    if (next_config_rom != NULL)
                                          |      ...
   PCI write finally pushed               |      fixup config rom
                                          |      ...
                                          |    unlock


It doesn't matter that the PCI write to ConfigROMmap finally happened
inside the other spinlocked section because the config rom update initiated
by ohci_set_config_rom() will not and should not be handled by the current
bus_reset_work. The next bus_reset_work is what should be handling the
new config rom fixups. That's what PATCH 2/2 addresses.

Regards,
Peter Hurley



