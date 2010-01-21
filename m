MIME-Version: 1.0
Sender: glikely@secretlab.ca
In-Reply-To: <4B58BF6A.6070303@fnac.net>
References: <4B58BF6A.6070303@fnac.net>
From: Grant Likely <grant.likely@secretlab.ca>
Date: Thu, 21 Jan 2010 13:59:31 -0700
Message-ID: <fa686aa41001211259v6e1c3e41mf1e94949e5597dea@mail.gmail.com>
Subject: Re: /dev/fw major not constant (embedded mdev devtmpfs ieee1394)
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Paul Chavent <paul.chavent@fnac.net>
Cc: busybox@busybox.net, linux1394-devel@lists.sourceforge.net, linux-hotplug@vger.kernel.org, libdc1394-devel@lists.sourceforge.net, linux-embedded@vger.kernel.org

On Thu, Jan 21, 2010 at 1:56 PM, Paul Chavent <paul.chavent@fnac.net> wro=
te:
> Hi.
>
> I'am working on an embedded gnu/linux system that allow to capture an
> ieee1394 stream.
[...]
> But when i needed to modify my kernel configuration, it has changed the
> major number of /dev/fw*.
[...]
> The linux ieee1394 wiki people give me some idea
> (http://marc.info/?t=3D126390679500003&r=3D1&w=3D2) :
> =A0- maintain a local patch for making the major constant
> =A0- use devtmpfs
>
> I prefer to try devtmpfs, but i would like to have your opinion on how wo=
uld
> you do for me ?

devtmpfs is probably your best bet as that is what it is designed for.
 You can also run a trivial script at boot to read /proc/devices and
create the device nodes as described in chapter 3, page 47 of LDD3:

http://lwn.net/images/pdf/LDD3/ch03.pdf

g.

--=20
Grant Likely, B.Sc., P.Eng.
Secret Lab Technologies Ltd.



