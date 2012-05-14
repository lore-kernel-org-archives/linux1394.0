MIME-Version: 1.0
Sender: yhlu.kernel@gmail.com
In-Reply-To: <4FB0A6F6.9050504@ladisch.de>
References: <bug-43244-4803@https.bugzilla.kernel.org/>
	<20120513221357.7574ae79@stein> <4FB0A6F6.9050504@ladisch.de>
Date: Sun, 13 May 2012 23:39:10 -0700
Message-ID: <CAE9FiQXA4C8hACXChokL4CZVBDhdh17Qs7tngn5q-pS0U5=bPQ@mail.gmail.com>
Subject: Re: [Bug 43244] New: firewire_ohci prevents boot
From: Yinghai Lu <yinghai@kernel.org>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Rob Allen <ra-kernel@hotmail.co.uk>, linux-pci@vger.kernel.org, bugzilla-daemon@bugzilla.kernel.org, Ram Pai <linuxram@us.ibm.com>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Sun, May 13, 2012 at 11:32 PM, Clemens Ladisch <clemens@ladisch.de> wrot=
e:
> Stefan Richter wrote:
>> On May 13 bugzilla-daemon@bugzilla.kernel.org wrote:
>>> https://bugzilla.kernel.org/show_bug.cgi?id=3D43244
>>>
>>> firewire_ohci: Failed to set Link Power Status
>>>
>>> Afterwards, the machine is completely dead (ignoring Magic SysRq), requ=
iring
>>> holding the power button to get anywhere.
>>>
>>> Blacklisting firewire_ohci allows the kernel to boot okay.
>>>
>>> Having experimented with Ubuntu's mainline kernel builds, it seem to ha=
ve been
>>> introduced between 3.1.0-rc2 (working) and 3.1.0-rc3.
>>
>> 0a:09.0 CardBus bridge: O2 Micro, Inc. OZ711MP1/MS1 MemoryCardBus Contro=
ller (rev 21)
>> 0a:09.1 CardBus bridge: O2 Micro, Inc. OZ711MP1/MS1 MemoryCardBus Contro=
ller (rev 21)
>> 0a:09.4 FireWire (IEEE 1394): O2 Micro, Inc. Firewire (IEEE 1394) (rev 0=
2) (prog-if 10 [OHCI])
>>
>> $ git shortlog v3.1-rc2..v3.1-rc3 drivers/firewire/
>>
>> Stefan Richter (3):
>> =A0 =A0 =A0 firewire: cdev: fix 32 bit userland on 64 bit kernel compat =
corner cases
>> =A0 =A0 =A0 firewire: ohci: fix DMA unmapping in an error path
>> =A0 =A0 =A0 firewire: core: handle ack_busy when fetching the Config ROM
>>
>> None of that code is in the path that is taken up to and after "failed to
>> set Link Power Status". =A0Hence the bug was most certainly not introduc=
ed
>> by these but
>> =A0 - either outside v3.1-rc2..v3.1-rc3, and the bisection went wrong
>> =A0 =A0 due to a false negative,
>> =A0 - or inside v3.1-rc2..v3.1-rc3 but due to some changes to the kernel
>> =A0 =A0 or to the kernel configuration that are not directly related to
>> =A0 =A0 firewire.
>
> These integrated chips tend to have incestuous relationships between their
> PCI functions; it's possible that some CardBus change broke things.
>
> And indeed:
>
> $ git shortlog v3.1-rc2..v3.1-rc3 drivers/pci/
> ...
> Ram Pai (3):
> =A0 =A0 =A0PCI : ability to relocate assigned pci-resources
> =A0 =A0 =A0PCI: make cardbus-bridge resources optional
> =A0 =A0 =A0PCI: code and comments cleanup
>
> Yinghai Lu (2):
> =A0 =A0 =A0PCI: honor child buses add_size in hot plug configuration
> =A0 =A0 =A0PCI: make SRIOV resources optional
>
>
> I'm not sure how resource-related changes can result in something that lo=
oks
> like a power management issue, but maybe the chip doesn't allow register
> accesses after its resources are moved, or something like that. =A0Any id=
eas?
>

can you post full log with pci debug enabled with lastest upsteam kernel?

Thanks

Yinghai



