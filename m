Message-ID: <46431933.9090300@redhat.com>
Date: Thu, 10 May 2007 09:08:03 -0400
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
MIME-Version: 1.0
Subject: Re: use_sg != 0 assumption (was Re: [PATCH 5/9] Drop single buffer
	request support.)
References: <11787529952207-git-send-email-krh@redhat.com>
	<11787530023454-git-send-email-krh@redhat.com>
	<11787530031570-git-send-email-krh@redhat.com>
	<11787530031450-git-send-email-krh@redhat.com>
	<11787530043878-git-send-email-krh@redhat.com>
	<4642F627.5040400@s5r6.in-berlin.de>
In-Reply-To: <4642F627.5040400@s5r6.in-berlin.de>
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>, linux-scsi@vger.kernel.org

Stefan Richter wrote:
> Kristian H=F8gsberg wrote:
>> The SCSI layer only passes sg requests down, so drop the
>> use_sg =3D=3D 0, request_bufflen !=3D 0 case.
>>
>> Signed-off-by: Kristian Hoegsberg <krh@redhat.com>
>> ---
>>  drivers/firewire/fw-sbp2.c |   43 +------------------------------------=
------
>>  1 files changed, 1 insertions(+), 42 deletions(-)
>=20
> [...]
>=20
>> @@ -1063,21 +1035,8 @@ static int sbp2_scsi_queuecommand(struct scsi_cmn=
d *cmd, scsi_done_fn_t done)
>>  		orb->request.misc |=3D
>>  			COMMAND_ORB_DIRECTION(SBP2_DIRECTION_TO_MEDIA);
>>=20=20
>> -	if (cmd->use_sg) {
>> -		if (sbp2_command_orb_map_scatterlist(orb) < 0)
>> -			goto fail_map_payload;
>> -	} else if (cmd->request_bufflen > SBP2_MAX_SG_ELEMENT_LENGTH) {
>> -		/*
>> -		 * FIXME: Need to split this into a sg list... but
>> -		 * could we get the scsi or blk layer to do that by
>> -		 * reporting our max supported block size?
>> -		 */
>> -		fw_error("command > 64k\n");
>> +	if (cmd->use_sg && sbp2_command_orb_map_scatterlist(orb) < 0)
>>  		goto fail_map_payload;
>> -	} else if (cmd->request_bufflen > 0) {
>> -		if (sbp2_command_orb_map_buffer(orb) < 0)
>> -			goto fail_map_payload;
>> -	}
>>=20=20
>>  	fw_memcpy_to_be32(&orb->request, &orb->request, sizeof orb->request);
>>=20=20
>=20
> Would a BUG_ON(cmd->use_sg =3D=3D 0); be in order?

That's a good idea, though it needs to be

   BUG_ON(cmd->usg_sg =3D=3D 0 && cmd->request_bufflen > 0);

since commands with no payload have use_sg =3D=3D 0 and request_bufflen =3D=
=3D 0.

Kristian





