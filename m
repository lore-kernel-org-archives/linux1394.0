Date: Sat, 1 Dec 2012 15:27:42 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 2/3] staging/fwserial: Limit tx/rx to 1394-2008 spec
	maximum
Message-ID: <20121201152742.5a75dc71@stein>
In-Reply-To: <1354132284-3268-3-git-send-email-peter@hurleysoftware.com>
References: <1354132284-3268-1-git-send-email-peter@hurleysoftware.com>
	<1354132284-3268-3-git-send-email-peter@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux1394-devel@lists.sourceforge.net

On Nov 28 Peter Hurley wrote:
> Per this conversation https://lkml.org/lkml/2012/11/27/587
> limit the maximum transmission to the IEEE 1394-2008 specification
> maximum size of 4096 bytes for asynchronous packets.
>=20
> Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
> ---
>  drivers/staging/fwserial/TODO       | 3 ---
>  drivers/staging/fwserial/fwserial.c | 2 +-
>  drivers/staging/fwserial/fwserial.h | 6 +++---
>  3 files changed, 4 insertions(+), 7 deletions(-)
>=20
> diff --git a/drivers/staging/fwserial/TODO b/drivers/staging/fwserial/TODO
> index 7269005..ffe47d1 100644
> --- a/drivers/staging/fwserial/TODO
> +++ b/drivers/staging/fwserial/TODO
> @@ -12,9 +12,6 @@ TODOs
>  1. This driver uses the same unregistered vendor id that the firewire co=
re does
>       (0xd00d1e). Perhaps this could be exposed as a define in
>       firewire-constants.h?
> -2. MAX_ASYNC_PAYLOAD needs to be publicly exposed by core/ohci
> -   - otherwise how will this driver know the max size of address window =
to
> -     open for one packet write?
>  3. Maybe device_max_receive() and link_speed_to_max_payload() should be
>       taken up by the firewire core?
>  4. To avoid dropping rx data while still limiting the maximum buffering,
> diff --git a/drivers/staging/fwserial/fwserial.c b/drivers/staging/fwseri=
al/fwserial.c
> index 61ee290..d03a7f5 100644
> --- a/drivers/staging/fwserial/fwserial.c
> +++ b/drivers/staging/fwserial/fwserial.c
> @@ -179,7 +179,7 @@ static void dump_profile(struct seq_file *m, struct s=
tats *stats)
>  /* Returns the max receive packet size for the given card */
>  static inline int device_max_receive(struct fw_device *fw_device)
>  {
> -	return 1 <<  (clamp_t(int, fw_device->max_rec, 8U, 13U) + 1);
> +	return 1 <<  (clamp_t(int, fw_device->max_rec, 8U, 11U) + 1);
>  }
>=20=20
>  static void fwtty_log_tx_error(struct fwtty_port *port, int rcode)

The change is OK, but the overall function is debatable.
  - The term 'card' in the comment is IMO confusing.  In the firewire
    subsystem, 'card' is the parent device of a local node's fw_device.
  - Why the lower clamp value?  Are you expecting buggy firmwares which
    set bus_info_block.max_rec lower than actually supported?  I have
    never seen such a bug; but if it existed, it is of course easy to miss.
    I have only ever seen one occurrence of a too low
    bus_info_block.link_spd value in an SBP-2 bridge, where the firmware
    programmer apparently copied firmware from an older S400 device series
    to a newer S800 series and forgot to adapt that value.  But I am not
    aware of such mistakes notably in OHCI-1394 devices which will for the
    time being be the only devices that your driver deals with as peer
    devices.
    All in all, it seems to me that it is safer to take fw_device->max_rec
    at face value.
  - Why the upper clamp value?  The only call site of this function also
    looks at the payload limit imposed by the connection speed between
    local node and peer, so you get the speed-dependent upper limit there
    correctly and appropriately.

By the way, at least devices which are OHCI v1.0/ v1.1/ v1.2-draft
compliant or RFC 2734 compliant are required by specification to support
max_rec of 8 (512 bytes) or more.

> diff --git a/drivers/staging/fwserial/fwserial.h b/drivers/staging/fwseri=
al/fwserial.h
> index 8b572ed..caa1c1e 100644
> --- a/drivers/staging/fwserial/fwserial.h
> +++ b/drivers/staging/fwserial/fwserial.h
> @@ -374,10 +374,10 @@ static inline void fwtty_bind_console(struct fwtty_=
port *port,
>   */
>  static inline int link_speed_to_max_payload(unsigned speed)
>  {
> -	static const int max_async[] =3D { 307, 614, 1229, 2458, 4916, 9832, };
> -	BUILD_BUG_ON(ARRAY_SIZE(max_async) - 1 !=3D SCODE_3200);
> +	static const int max_async[] =3D { 307, 614, 1229, 2458, };
> +	BUILD_BUG_ON(ARRAY_SIZE(max_async) - 1 !=3D SCODE_800);
>=20=20
> -	speed =3D clamp(speed, (unsigned) SCODE_100, (unsigned) SCODE_3200);
> +	speed =3D clamp(speed, (unsigned) SCODE_100, (unsigned) SCODE_800);
>  	if (limit_bw)
>  		return max_async[speed];
>  	else

The reasoning behind the table and behind the limit_bw module parameter is
mistaken.  As long as there are packets pending, asynchronous traffic will
always utilize all available bandwidth minus what is currently used by
isochronous traffic, no matter how small or large the packets are.

If you are worried about leaving enough bandwidth for isochronous traffic,
don't be.  Isochronous arbitration always wins over asynchronous
arbitration.

This also includes that you need not worry about an asynchronous packet or
a sequence of asynchronous packets not fitting exactly into 0.2 =C2=B7 125 =
=C2=B5s.
The isochronous cycle is allowed to last a bit longer or a bit shorter
than 125 =C2=B5s.  The cycle master ensures that the moving average of the
isochronous cycle period is 125 =C2=B5s.  What is going on there is called =
cycle
jitter, and it is perfectly normal and you neither need to nor are able to
prevent it in your driver even if you wanted to.

But if your intent wasn't actually concerned with isochronous traffic,
and instead you thought about being extra-fair to other asynchronous
traffic, then the approach via payload size is not ging to achieve that
either.  You would have to rate-limit the traffic which your driver
produces by some other means.

By the way, you should define static variables in *.c files, not in *.h
files.  And you should probably not define a static const array in the body
of a function which is declared inline.  (Well, I guess a properly
optimizing compiler will collapse all instances of such inlined arrays
into a single one within the scope of one *.c file.  But if that inline
function were to be used in several *.c files, the compiler would produce
respectively many array instances.)
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D-- =3D=3D-- ----=3D
http://arcgraph.de/sr/



