From: Andreas Schwab <schwab@suse.de>
Subject: Re: [stable] [PATCH] sbp2: fix check of return value
	of	hpsb_allocate_and_register_addrspace
References: <tkrat.f195e45ae32b9c02@s5r6.in-berlin.de>
	<20060603013515.GV18769@moss.sous-sol.org>
	<44814A63.1080707@s5r6.in-berlin.de> <44815283.7080306@tls.msk.ru>
Date: Sat, 03 Jun 2006 11:31:27 +0200
In-Reply-To: <44815283.7080306@tls.msk.ru> (Michael Tokarev's message of "Sat, 
	03 Jun 2006 13:12:35 +0400")
Message-ID: <jemzcu7fgw.fsf@sykes.suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Michael Tokarev <mjt@tls.msk.ru>
Cc: Jody McIntyre <scjody@modernduck.com>, Ben Collins <bcollins@ubuntu.com>, linux-kernel@vger.kernel.org, Chris Wright <chrisw@localhost>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Michael Tokarev <mjt@tls.msk.ru> writes:

> Stefan Richter wrote:
>> Chris Wright wrote:
>>> * Stefan Richter (stefanr@s5r6.in-berlin.de) wrote:
>> ....
>>>> +++ linux-2.6.17-rc5/drivers/ieee1394/sbp2.c    2006-06-03
>>>> 01:54:23.000000000 +0200
>>>> @@ -845,7 +845,7 @@ static struct scsi_id_instance_data *sbp
>>>>             &sbp2_highlevel, ud->ne->host, &sbp2_ops,
>>>>             sizeof(struct sbp2_status_block), sizeof(quadlet_t),
>>>>             0x010000000000ULL, CSR1212_ALL_SPACE_END);
>>>> -    if (!scsi_id->status_fifo_addr) {
>>>> +    if (scsi_id->status_fifo_addr =3D=3D ~0ULL) {
>
> Umm.  Can this ~0ULL constant be #define'd to something?
> It's way too simple to mis-read it as NULL (or ~NULL whatever).

How about writing it as -1?

Andreas.

--=20
Andreas Schwab, SuSE Labs, schwab@suse.de
SuSE Linux Products GmbH, Maxfeldstra=DFe 5, 90409 N=FCrnberg, Germany
PGP key fingerprint =3D 58CA 54C7 6D53 942B 1756  01D3 44D5 214B 8276 4ED5
"And now for something completely different."



