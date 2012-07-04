Message-ID: <4FF49DF4.4080208@ladisch.de>
Date: Wed, 04 Jul 2012 21:48:04 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH] udev: persistent FireWire device names
References: <4FF47870.3020509@ladisch.de>
	<CAPXgP12EniM+jpMZQ74S=o+74SdugUOUbEfH5Sv1_w+dNvMTCw@mail.gmail.com>
In-Reply-To: <CAPXgP12EniM+jpMZQ74S=o+74SdugUOUbEfH5Sv1_w+dNvMTCw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kay Sievers <kay@vrfy.org>
Cc: linux1394-devel@lists.sourceforge.net, linux-hotplug@vger.kernel.org

Kay Sievers wrote:
> On Wed, Jul 4, 2012 at 7:08 PM, Clemens Ladisch <clemens@ladisch.de> wrote:
>>  Makefile.am                        |    1 +
>>  rules/60-persistent-firewire.rules |   26 ++++++++++++++++++++++++++
>>  2 files changed, 27 insertions(+), 0 deletions(-)
>
> What is this useful for? Firewire is by definiton a hotplug bus, and
> application dealing with raw firewire nodes, need to manage that
> anyway.

Most normal applications indeed do this.

> what kind of problem would that solve, that isn't better solved at
> the application level?

There are several testing and debugging tools where devices are
selected not by their capabilities but by their identity.
It would certainly be possible to add code to lookup devices by
their GUID or name, but having udev create a bunch of symlinks
is much simpler.


Regards,
Clemens



