Date: Mon, 13 Jul 2026 11:09:55 +0000
From: AreYouLoco? <areyouloco@paranoici.org>
Subject: Re: [RFC PATCH] firewire: ohci: disable MSI on Agere/LSI FW643 rev 8
In-Reply-To: <20260713104540.GA21068@sakamocchi.jp>
References: <CAEaDZPyoFMScWqZs+4gUo68pF3pvuaZL+9z_Br=xdXs28POfoQ@mail.gmail.com>
 <20260713104540.GA21068@sakamocchi.jp>
Message-ID: <7FE68ABC-ABF9-4F36-BEC2-7BBF7CC9ED7E@paranoici.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, Takashi Sakamoto <o-takashi@sakamocchi.jp>, Tchirek Afra <yhyhyhyhgsgsgsgs@gmail.com>

>From my tests on MBP 9.1 I also had to disable MSI for this chipset to work=
 and detect audio interfaces at all. But I have another Strix Point platfor=
m with same LSI FW643 chipset as full size PCIe card and there MSI interrup=
ts work fine. So indeed might be Apple platform specific not chipset specif=
ic.

On Stix Point working set of quirks is 0x48 or 0x49. Both work 0x49 seem to=
 make hot-plug working.

1394a extensions I disabled because one of my interfaces do not support it.=
 The other does. So this may vary for particular use case.

BR,
Orest

On 13 July 2026 10:45:40 UTC, Takashi Sakamoto <o-takashi@sakamocchi.jp> wrote:
>Hi,
>
>On Sat, Jul 11, 2026 at 10:52:22AM -0400, Tchirek Afra wrote:
>> Sent as RFC because the failure is so far characterized on a single
>> machine; if scoping the quirk to Apple systems is preferred, I am
>> happy to rework it.
>
>When I faced the issue caused by a specific combination of hardware[1],
>I utilized CPU feature flag (X86_FEATURE_ZEN), the PCI ID for the specific
>1394 OHCI hardware (PCI_VENDOR_ID_VIA/PCI_DEVICE_ID_VIA_VT630X), and the
>PCI ID for bus bridge (PCI_VENDOR_ID_ASMEDIA/PCI_DEVICE_ID_ASMEDIA_ASM108X=
).
>
>I don't know exactly how to predict your issue on runtime, however the
>combination of hardware ID check would be more preferable change than the
>change applied widely.
>
>Does the machine (Apple MacBookPro 9.1) have any specific PCIe bus
>hardware?
>
>[1]https://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git/=
commit/?id=3Dac9184fbb847
>
>
>Regards
>
>Takashi Sakamoto
>
>> The system also reports an incomplete firmware DMAR table:
>>=20
>>   DMAR-IR: [Firmware Bug]: ioapic 2 has no mapping iommu,
>>   interrupt remapping will be disabled
>>=20
>> Therefore, a platform-specific interaction cannot yet be excluded.
>>=20
>> Tested on:
>>   Apple MacBookPro9,1, Debian 13, kernel 6.12.85+deb13-amd64,
>>   default kernel parameters (IOMMU enabled)
>>   03:00.0 FireWire (IEEE 1394) [0c00]: LSI Corporation FW643 [TrueFire]
>>     PCIe 1394b Controller [11c1:5901] (rev 08)
>>=20
>> Failure signature while MSI is enabled:
>>   IntEvent =3D 0x04738071 (busReset, selfIDComplete, RQPkt pending)
>>   firewire_ohci count in /proc/interrupts frozen (78079 -> 78079 / 4s)
>>   PhyControl register reads and writes keep completing
>>=20
>> During all three tests the local recovery scripts deployed on this
>> machine were present but took no action (their logs show only
>> "already healthy"), so the results are attributable to the quirk
>> alone.
>>=20
>> With firewire_ohci.quirks=3D0x10 (INTx):
>>   cold boot enumeration: pass (device visible within 7s)
>>   cable unplug/replug re-enumeration: pass (about 1s)
>>   suspend/resume rediscovery: pass
>>=20
>> Based on mainline commit dd3210c47e8d3ac6b4e9141fc68acc03b38c0ba3.
>>=20
>>  drivers/firewire/ohci.c | 4 ++++
>>  1 file changed, 4 insertions(+)
>>=20
>> diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
>> index 8153d62..175d6ad 100644
>> --- a/drivers/firewire/ohci.c
>> +++ b/drivers/firewire/ohci.c
>> @@ -3624,6 +3624,10 @@ static int pci_probe(struct pci_dev *dev,
>>  			ohci->quirks =3D ohci_quirks[i].flags;
>>  			break;
>>  		}
>> +	if (dev->vendor =3D=3D PCI_VENDOR_ID_ATT &&
>> +	    dev->device =3D=3D PCI_DEVICE_ID_AGERE_FW643 &&
>> +	    dev->revision =3D=3D 8)
>> +		ohci->quirks |=3D QUIRK_NO_MSI;
>>  	if (param_quirks)
>>  		ohci->quirks =3D param_quirks;
>>=20
>> --=20
>> 2.47.3
>
>
>_______________________________________________
>mailing list linux1394-devel@lists.sourceforge.net
>https://lists.sourceforge.net/lists/listinfo/linux1394-devel



