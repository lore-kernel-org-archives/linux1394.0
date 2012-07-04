MIME-Version: 1.0
In-Reply-To: <4FF47870.3020509@ladisch.de>
References: <4FF47870.3020509@ladisch.de>
From: Kay Sievers <kay@vrfy.org>
Date: Wed, 4 Jul 2012 19:22:32 +0200
Message-ID: <CAPXgP12EniM+jpMZQ74S=o+74SdugUOUbEfH5Sv1_w+dNvMTCw@mail.gmail.com>
Subject: Re: [PATCH] udev: persistent FireWire device names
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-hotplug@vger.kernel.org

On Wed, Jul 4, 2012 at 7:08 PM, Clemens Ladisch <clemens@ladisch.de> wrote:
> ---
>  Makefile.am                        |    1 +
>  rules/60-persistent-firewire.rules |   26 ++++++++++++++++++++++++++
>  2 files changed, 27 insertions(+), 0 deletions(-)

What is this useful for? Firewire is by definiton a hotplug bus, and
application dealing with raw firewire nodes, need to manage that
anyway. It's very much like USB, we don't do anything like that for
USB either, because we require the apps to cope with the nature of the
bus, and don't want them to expect predictable device nodes for the
raw access.

There is no legacy to support for firewire, like we need to do for
most other of the persistent stuff. So, what kind of problem would
that solve, that isn't better solved at the application level?

Kay



