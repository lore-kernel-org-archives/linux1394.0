MIME-Version: 1.0
Sender: hoegsberg@gmail.com
In-Reply-To: <20090803144916.GA3913@redhat.com>
References: <20090803144916.GA3913@redhat.com>
Date: Mon, 3 Aug 2009 17:46:23 -0400
Message-ID: <59ad55d30908031446t57c77081hb08c32eb615ad325@mail.gmail.com>
Subject: Re: Speaking of Nosy
From: =?UTF-8?Q?Kristian_H=C3=B8gsberg?= <krh@bitplanet.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net, stefanr@s5r6.in-berlin.de, jwoithe@localhost

On Mon, Aug 3, 2009 at 10:49 AM, Jay Fenlason<fenlason@redhat.com> wrote:
> I have a modified version of Nosy which uses an mmap()ed buffer for
> communication between the kernel and userspace. =C2=A0It's much faster th=
an
> the original Nosy implementation. =C2=A0This can be important if you're
> attempting to monitor streaming devices like video and audio (or
> firewire-net undergoing a load test). =C2=A0I think it's beta-quality cod=
e,
> but it Works For Me(TM). =C2=A0If anyone is interested in trying it out,
> let me know. =C2=A0If enough people try it and it works for them, I'll ma=
ke
> a release of it.

If you do make a release, please call it something else.

thanks,
Kristian



