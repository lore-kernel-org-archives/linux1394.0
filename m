MIME-Version: 1.0
In-Reply-To: <20110904184735.26941b08@stein>
References: <CAKYaK8vFJNgGqO5T9TBsO+bzZ_KKhe=My0GNB3Cm+KbSPAXajA@mail.gmail.com>
	<4E63153A.5060805@gatzka.org>
	<CAKYaK8sHUmqMUYSfh3abaYXgPnEhzTqU8Fbh0LUbHyj7jtC5Gw@mail.gmail.com>
	<4E63A3F8.1080904@gatzka.org> <20110904184735.26941b08@stein>
From: Nikita Kitaev <nikitakit@gmail.com>
Date: Sun, 4 Sep 2011 22:22:34 -0700
Message-ID: <CAKYaK8ujBqt4gbeLfrbv=NQp8fSgXYekEtOpe+4wxK8hjmgB8A@mail.gmail.com>
Subject: Re: firewire_ohci register access failure [Fujitsu Lifebook T901]
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

I haven't been seeing any more of them. Thank you for the fix.

On Sun, Sep 4, 2011 at 9:47 AM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> On Sep 04 Stephan Gatzka wrote:
>>
>> > 0c:00.0 FireWire (IEEE 1394): O2 Micro, Inc. Device 11f7 (rev 05)
>>
>> Never heard of this device. Quick googleing didn't gave me a datasheet.
>> Without a datasheet that's hard to solve.
>
> This happens to be the same device as in
> https://bugs.launchpad.net/ubuntu/+source/linux/+bug/801719 .
> That bug was also gathered from Ubuntu 11.04 but from Dell laptops.
>
> A fix for this bug has been posted and waits to be sent upstream:
> http://user.in-berlin.de/~s5r6/linux1394/pending/1324-firewire-ohci-add-no-msi-quirk-for-o2micro-controller.patch
>
> Nikita, if you run "modprobe -r firewire-ohci" and then "modprobe
> firewire-ohci quirks=0x10", are there still register access failures
> logged after that second modprobe?
> --
> Stefan Richter
> -=====-==-== =--= --=--
> http://arcgraph.de/sr/
>



