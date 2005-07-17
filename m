Message-ID: <42DB3526.9050009@cs.uni-sb.de>
From: Philipp Slusallek <slusallek@cs.uni-sb.de>
MIME-Version: 1.0
Subject: Re: changes to ieee1394/sbp2 outside of linux1394.org
References: <20050715005309.GB14816@ime.usp.br> <20050715014312.GI13229@phunnypharm.org> <20050715155332.GA3954@ime.usp.br> <20050715172854.GJ13229@phunnypharm.org> <20050715185034.GA3903@ime.usp.br> <20050715205741.GN13229@phunnypharm.org> <20050716014225.GA9733@ime.usp.br> <20050716155637.GA22044@phunnypharm.org> <20050716164202.GA3846@ime.usp.br> <20050717165712.GA7883@phunnypharm.org> <20050717191832.GB15629@ime.usp.br> <42DAB58F.4000801@s5r6.in-berlin.de> <42DAF44D.2040500@ime.usp.br> <42DAE951.1080209@s5r6.in-berlin.de>
In-Reply-To: <42DAE951.1080209@s5r6.in-berlin.de>
Content-Type: multipart/mixed;
 boundary="------------010900060009010905030602"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jul 17 21:54:46 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux-scsi@vger.kernel.org, linux1394-devel@lists.sourceforge.net, =?ISO-8859-1?Q?Rog=E9rio_Brito?= <rbrito@ime.usp.br>, Ben Collins <bcollins@debian.org>

This is a multi-part message in MIME format.
--------------010900060009010905030602
X-MIME-Autoconverted: from 8bit to quoted-printable by uni-sb.de id j6I4oxgX001396
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable

Hi all,

Stefan Richter wrote:
> Rog=E9rio Brito wrote:
>>Stefan Richter wrote:
>>>But didn't you add type 14 (RBC disk) and its association with sd_mod
>>>to your distro's scsi.agent script already...?
>>
>>Yes, I did. I'm using a patched scsi.agent as per your recommendation.
>=20
> [...]
>=20
>>I am now slightly puzzled.
> Me too.

I though everyone would notice it: There is an "S" missing in the=20
rbc-disk line from Rogerio's scsi.agent file.

> The changes you suggested are trivial indeed and hwere is what my
> scsi.agent file has:
>=20=20
>  - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - =
- -
>  dumont:~# grep sd_mod /etc/hotplug/scsi.agent
>      0)		TYPE=3Ddisk ;	MODULES=3Dsd_mod ;;
>      7)		TYPE=3Dmod ;	MODULES=3Dsd_mod ;;
>      14)		TYPE=3Drbc-disk ;  MODULE=3Dsd_mod ;;


	Philipp

--------------010900060009010905030602
Content-Type: text/x-vcard; charset=utf-8;
 name="slusallek.vcf"
Content-Disposition: attachment;
 filename="slusallek.vcf"
Content-Transfer-Encoding: 7bit

begin:vcard
fn:Philipp Slusallek
n:Slusallek;Philipp
org:Saarland University;Computer Graphics Group
adr;quoted-printable:;;Im Stadtwald, Geb. 36.1;Saarbr=C3=BCcken;;66123;Germany
email;internet:slusallek@cs.uni-sb.de
title:Prof. Dr.-Ing.
tel;work:+49 681 302 3831
tel;fax:+49 681 302 3843
tel;home:+49 6897 568904
tel;cell:+49 173 659 2518
x-mozilla-html:FALSE
url:http://graphics.cs.uni-sb.de
version:2.1
end:vcard


--------------010900060009010905030602--



