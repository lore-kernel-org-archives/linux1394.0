Subject: Re: libdc1394 don't detect a digital camera(camcorder)
From: Damien Douxchamps <ddouxcha@tele.ucl.ac.be>
In-Reply-To: <PHEOIGPGKCLNIHIPEEGCEEDPCAAA.renige@netian.com>
References: <PHEOIGPGKCLNIHIPEEGCEEDPCAAA.renige@netian.com>
Message-Id: <1034704871.3036.22.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 14 09:29:05 2002
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

On Tue, 2002-10-08 at 04:51, =EC=9D=B4=EC=A3=BC=EC=84=B1 wrote:
> Hello.
> i am using a kernel version 2.4.18, ieee1394 driver(last version download=
ed in CVS), installed libraw1394(last version), libdc1394(last version). bu=
t libdc1394 don't detected a digital camera. i tested using libdc1394 test =
program in example folder
> i confirm checking a digital camera part is a problem.=20
>=20
> libdc1394 checking procedure is following
> 1. libdc1394 check a unit_spec_ID that inform whether digital camera is o=
r not.
> 2. libdc1394 check a unit_sw_version that inform software version
>=20
> In my case checking a unit_spec_ID is performed well, but checking unit_s=
w_version is not performed.
> in1394-based Digital Camera Specification, unit_sw_version must be 0x0001=
00 or 0x000102 but in my case unit_sw_version is 0x100001.

As Dan suggested, you can try to hardtype a test for your peculiar
sw_version (just change the tests with 0x000100 with your 0x100001).
Since you might read/write on bad ROM locations, this could be bad for
your camera. Be sure about what you do! ;-)

If you have a Point Grey camera, you can download the latest libdc1394
CVS. It has additional unit_sw_version checks for all Point Grey cameras
models that are IIDC compatible.

> because i tested a digital corder as dvgrab, dvgrab is working well, i th=
ink digital camera is woring well using 1394.
> i comfirm a Hardware Compatibility List in www.linux1394.org site. my mod=
el is not list.

You can visit
http://www.tele.ucl.ac.be/PEOPLE/DOUXCHAMPS/ieee1394/cameras
which is an industrial 1394 camera list. If your camera is not listed,
please send me some info so that I can list it. You will be able to use
under Linux all cameras that are IIDC comptatible.

> my model is not support in1394-based Digital Camera Specification?
> if that is not, how can i solve a this problem..

If you see a 'no' for IIDC compatibility in the above-mentioned list,
you will have to go through the manufacturer low-level datasheets to
have it working. Unless it is THE camera you need, you'd probably better
buy a new one that is IIDC compliant.

Damien





