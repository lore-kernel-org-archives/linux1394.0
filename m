Date: Tue, 28 Aug 2007 09:15:43 -0700
From: Andrew Burgess <aab@cichlid.com>
Message-Id: <200708281615.l7SGFhLw027414@cichlid.com>
Subject: Re: Firewire lockup on 2.6.22.3 in SMP but not UP, old drivers
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

>Andrew Burgess wrote:
>> I got my flashlight and looked and mine is a 6307 that reports
>> as rev 80 yet the juju driver misidentifies it as OHCI 1.0

>05:04.0 FireWire (IEEE 1394): VIA Technologies, Inc. IEEE 1394 Host
>Controller (rev 80)

>Aug 27 20:03:56 stein firewire_ohci: Added fw-ohci device 0000:05:04.0,
>OHCI version 1.10

Well that's odd. What drivers? I'm using 2.6.22.5




