Message-ID: <4A803E28.1080407@s5r6.in-berlin.de>
Date: Mon, 10 Aug 2009 17:35:04 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Exports in the JuJu stack
References: <E3D30CC4-F39D-4193-AA3F-7DBFE6E19D51@mhlabs.com>
	<59ad55d30908100818n5a3306a3ud698a4a6c5486b6a@mail.gmail.com>
In-Reply-To: <59ad55d30908100818n5a3306a3ud698a4a6c5486b6a@mail.gmail.com>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Kristian H=F8gsberg wrote:
> On Fri, Aug 7, 2009 at 2:00 AM, B.J. Buchalter<bj@mhlabs.com> wrote:
>> Hi Folks,
>>
>> It does not seem like the current (2.6.30) implementation of the
>> firewire-core exports any access to the isochronous infrastructure to
>> other kernel modules, nor does it provide an API for adding units to
>> the ConfigRom.
>=20
> The fw_core_add_descriptor() and fw_core_remove_descriptor() functions
> allows you to add immediate keys and unit directories to the root
> directory of the config rom.  They are exported API and used by the
> core stack and the cdev and net modules and have been part of the
> stack API since the beginning.

They were exported until 2.6.25 inclusive, unexported from 2.6.26(-rc)
onwards because there was no modular user, and have been exported again
in 2.6.31(-rc) because the IPv4 networking driver uses them now.  :-)
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D--=3D =3D--- -=3D-=3D-
http://arcgraph.de/sr/



