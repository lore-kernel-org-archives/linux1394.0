MIME-Version: 1.0
Sender: cfkarsten@gmail.com
In-Reply-To: <20110703173926.2bfa60b8@stein>
References: <CADmzSSj4ky4g0MPMJwi0TZAkvC+7NpJswwUdxuLHsTvzFOgJ8Q@mail.gmail.com>
	<20110703165932.624c9fcf@stein> <20110703173926.2bfa60b8@stein>
From: Carl Karsten <carl@personnelware.com>
Date: Sun, 3 Jul 2011 23:13:47 -0500
Message-ID: <CADmzSSh2eJNdMqSZiPceOg_G2nSFrWe0pA2mZ6MfZkNn_Fy7AA@mail.gmail.com>
Subject: Re: [PATCH] firewire: ohci: skip soft reset retries after card
	ejection
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Jul 3, 2011 at 10:39 AM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> The software reset in firewire-ohci's pci_remove does not have a great
> prospect of success if the card was already physically removed at this
> point. =A0So let's skip the 500 ms that were spent in retries here.
>
> Also, replace a defined constant by its open-coded value. =A0This is not a
> constant from a specification but an arbitrarily chosen retry limit. =A0It
> was only used in this single place.
>
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
> =A0drivers/firewire/ohci.c | =A0 12 ++++++++----
> =A01 file changed, 8 insertions(+), 4 deletions(-)
>
> Index: b/drivers/firewire/ohci.c
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> --- a/drivers/firewire/ohci.c
> +++ b/drivers/firewire/ohci.c
> @@ -253,7 +253,6 @@ static inline struct fw_ohci *fw_ohci(st
> =A0#define OHCI1394_MAX_PHYS_RESP_RETRIES 0x8
>
> =A0#define OHCI1394_REGISTER_SIZE =A0 =A0 =A0 =A0 0x800
> -#define OHCI_LOOP_COUNT =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A05=
00
> =A0#define OHCI1394_PCI_HCI_Control =A0 =A0 =A0 0x40
> =A0#define SELF_ID_BUF_SIZE =A0 =A0 =A0 =A0 =A0 =A0 =A0 0x800
> =A0#define OHCI_TCODE_PHY_PACKET =A0 =A0 =A0 =A0 =A00x0e
> @@ -1967,14 +1966,19 @@ static irqreturn_t irq_handler(int irq,
>
> =A0static int software_reset(struct fw_ohci *ohci)
> =A0{
> + =A0 =A0 =A0 u32 val;
> =A0 =A0 =A0 =A0int i;
>
> =A0 =A0 =A0 =A0reg_write(ohci, OHCI1394_HCControlSet, OHCI1394_HCControl_=
softReset);
>
> - =A0 =A0 =A0 for (i =3D 0; i < OHCI_LOOP_COUNT; i++) {
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 if ((reg_read(ohci, OHCI1394_HCControlSet) &
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0OHCI1394_HCControl_softReset) =
=3D=3D 0)
> + =A0 =A0 =A0 for (i =3D 0; i < 500; i++) {
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 val =3D reg_read(ohci, OHCI1394_HCControlSe=
t);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (!~val)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 return -ENODEV; /* Card was=
 ejected. */
> +
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (!(val & OHCI1394_HCControl_softReset))
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0return 0;
> +
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0msleep(1);
> =A0 =A0 =A0 =A0}
>

Is this in a public repo I can clone?


--=20
Carl K



