Subject: Re: fw_ohci_init takes 100 ms on Lenovo X60t during boot
References: <e6864219-08c1-a69f-0590-3b5fde8a9139@molgen.mpg.de>
From: Clemens Ladisch <clemens@ladisch.de>
Message-ID: <eb8d267c-2ab8-0ffa-5603-73e56f1c256a@ladisch.de>
Date: Wed, 16 Aug 2017 15:03:46 +0200
MIME-Version: 1.0
In-Reply-To: <e6864219-08c1-a69f-0590-3b5fde8a9139@molgen.mpg.de>
Content-Language: en-US
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Paul Menzel wrote:
> The major time is spent with 32 ms in `__alloc_workqueue_key`,

Conflicts with other memory-allocating code running in parallel.
There's nothing we can do about this.

> and with 71 ms in `__pci_register_driver`.
>>         =E2=86=92 pci_probe [firewire_ohci] (70.509 ms @ 3.481572)

Why can't this tool trace into this function?

Anyway, I guess that there is the same problem, i.e., some memory
allocations run into a global lock.

> Do you see away to speed this up?

There is a 50 ms sleep in ohci_enable() when waiting for LPS.  This
value is historical, and originally was used to wait once without
checking, so it should be possible to poll more often.

> As I don=E2=80=99t use Firewire during boot, is there some way to autoload
> that functionality after boot, when a =E2=80=9Ccable=E2=80=9D is plugged =
in?

The driver needs to initialize the hardware (and allocate memory for DMA)
to be able to detect that a cable has been plugged in.


Regards,
Clemens



