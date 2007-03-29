Message-ID: <460B6146.5040202@jenoptik.com>
Date: Thu, 29 Mar 2007 08:48:38 +0200
From: Christian Steineck <christian.steineck@jenoptik.com>
MIME-Version: 1.0
Subject: Re: raw1394 on juju
References: <m3vehc6b2b.fsf@dinky.bitplanet.net>	
	<45F11BD7.5010406@jenoptik.com>	
	<59ad55d30703090946g135ec790td9316faf2c4b1fc9@mail.gmail.com>	
	<46092476.3020305@jenoptik.com>
	<46094186.4010306@s5r6.in-berlin.de>	
	<59ad55d30703271139u3d442790l3c99ffc7b6ba07c6@mail.gmail.com>	
	<460A0A79.8050901@jenoptik.com>
	<59ad55d30703281130ga33425dyd89c14ec6f4e09ec@mail.gmail.com>
In-Reply-To: <59ad55d30703281130ga33425dyd89c14ec6f4e09ec@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Thanks for that. But it does not work. I get the following errors:

error: cannot unpack ff50fb74f342cbd1df47fabc61e2a88d8af82ecb from=20
/home/christian/src/git/libraw1394/.git/objects/pack/pack-a3a76ba28944e8bf1=
4615247a58f2d75dfc6a5e7.pack
<this one comes a big couple of times>

error: Unable to find 43ff08083e24e0a12e664d863acea68f23a76ed6 under=20
http://people.freedesktop.org/~krh/libraw1394.git/
Cannot obtain needed blob 43ff08083e24e0a12e664d863acea68f23a76ed6
while processing commit 5659d28c2de4a3b7ca1b9a77d847478303475996

What did i wrong?

ciao

christian

Kristian H=C3=B8gsberg schrieb:
> On 3/28/07, Christian Steineck <christian.steineck@jenoptik.com> wrote:
>> Unfortunately i am not able to fetch things out of a git repository,
>> because i am behind a proxy which prevents me from accessing ports other
>> than 80 and 21 :o/. Is there something like a automatically snapshot
>> system planned? ;o)
>
> I put a symlink out in my public_html, so you can clone it over http:
>
>  git clone http://people.freedesktop.org/~krh/libraw1394.git
>
> should work.
>
> cheers,
> Kristian
>





