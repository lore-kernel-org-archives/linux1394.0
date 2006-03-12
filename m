Message-ID: <4415064D.8060402@papillon.ru>
From: Rumjantsev Egor <rumjantsev@papillon.ru>
MIME-Version: 1.0
Subject: Re: Vendor_id and node_bus_match
References: <4413F4E5.2040701@papillon.ru> <4414072C.4000706@s5r6.in-berlin.de>
In-Reply-To: <4414072C.4000706@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar 12 21:35:02 2006
Content-Type: text/plain; charset="KOI8-R"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter =D0=C9=DB=C5=D4:
> Unit directories often lack a vendor_id. Root directories always have=20
> one. (It's actually called module_vendor_id in ISO/IEC 13213.) Note=20
> that we don't copy the vendor_id from the node entry to the unit=20
> directory. Therefore nodemgr_bus_match does only catch the rare cases=20
> where a unit directory has its own vendor ID whereas it ignores the=20
> vendor ID of the root directory.
>
> But I don't see how 2.4 and 2.6 should behave different there. Which=20
> particular release sublevels of 2.4 and 2.6 are you using?
>
> Does your device's ROM contain a vendor ID in a unit directory?
I'm using 2.4.29 and 2.6.14 sublevels of kernel. When i inserted my=20
driver in 2.4.29 kernel matching function find match both vendor_id and=20
specifier_id (as matching flags was set) but in 2.6.14 kernel matching=20
happens only if i set match on specifier_id. I inserted printk to=20
nodemgr_bus_match to find out what happened and i saw that vendor_id of=20
each device always equal 0.
In ConfigROM of my device vendor_id contain in bus_info_block, in=20
module_vendor_id and node_unique_id.

--=20
Egor Rumjantsev




