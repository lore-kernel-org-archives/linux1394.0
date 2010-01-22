MIME-Version: 1.0
Sender: ddennedy@gmail.com
In-Reply-To: <C5029C549AA03148AF1B73C0F27DC86D0152843C@mse2003.vanteonrdc.vanteon.com>
References: <C5029C549AA03148AF1B73C0F27DC86D0152843C@mse2003.vanteonrdc.vanteon.com>
Date: Fri, 22 Jan 2010 10:11:52 -0800
Message-ID: <27dd34e61001221011u61a31ddatd3545fffe7f34146@mail.gmail.com>
Subject: Re: libraw1394 2.0.4 bug fixes - correction
From: Dan Dennedy <dan@dennedy.org>
Content-Type: text/plain; charset="windows-1252"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Thireos, Mike" <mthireos@vanteon.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, Jan 22, 2010 at 9:15 AM, Thireos, Mike <mthireos@vanteon.com> wrote:
> Hi Dan:
>
> In my debugging I found a couple of issues in the code (2.0.4) when using
> the Juju driver from kernel 2.6.27.38. I have included fw.c with my fixes
> comment with my initials (MPT) for review. Please let me know your opinio=
n.
> I wasn=92t sure of the process for submitting fixes so I thought I would =
just
> send you this email.

Please resend this in unified diff without your MPT comment lines.
That is the conventional standard for submitting patches. Also,
include the linux1394-devel mailing list. Thanks.

>
> 1.=A0=A0=A0=A0=A0 Handle_lost_device was never being called.
>
> // MPT BUG FIX- driver sets POLLHUP | POLLERR
>
> //if (events =3D=3D EPOLLHUP)
>
> =A0if (events & EPOLLHUP)
>
> =A0{
>
> =A0=A0=A0=A0=A0=A0=A0 //=A0=A0=A0=A0=A0=A0=A0 printf ("handle_device_even=
t: handle:%x received EPOLLHUP
> (%x) device idx:%d\n",handle, events, i);
>
> =A0=A0=A0=A0=A0=A0=A0 return handle_lost_device(fwhandle, i);
>
> =A0 }
>
> 2.=A0=A0=A0=A0=A0 Fw_set_port incorrectly assigned remote device fd as io=
ctl_fd in the
> handle. When the remote device is removed, we lose our address registrati=
on
> and can no longer receive data from other devices. I moved the handle
> assignments underneath the local node check to make sure we save our local
> nodes data.
>
> // MPT BUG FIX
>
> // assign handle data for local node only, otherwise we are confused after
> bus reset, we lose address registration be ioctl_fd was for a remote devi=
ce
> and was removed
>
> if (reset.node_id =3D=3D reset.local_node_id)
>
> {
>
> =A0=A0=A0=A0=A0=A0=A0 handle->local_device =3D &handle->devices[i];
>
> =A0=A0=A0 =A0=A0=A0 handle->generation =3D reset.generation;
>
> =A0=A0=A0=A0=A0=A0=A0 handle->abi_version =3D get_info.version;
>
> =A0=A0=A0 =A0=A0=A0 if (handle->iso.filename =3D=3D NULL)
>
> =A0=A0=A0=A0=A0=A0=A0 {
>
> =A0=A0=A0 =A0=A0=A0 =A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 memcpy(&ha=
ndle->reset, &reset, sizeof handle->reset);
>
> =A0=A0=A0 =A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 handle->=
iso.filename =3D handle->devices[i].filename;
>
> =A0=A0=A0 =A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 handle->=
ioctl_fd =3D fd;
>
> =A0=A0=A0=A0=A0=A0=A0=A0 }
>
> }
>
>
>
> 3.=A0=A0=A0=A0=A0 Scan_devices. I changed this to make sure we counted lo=
cal ports
> correctly before I found the fw_set_port problem. This code is clearer th=
at
> we are looking for local ports.
>
>
>
> // MPT BUG FIX - only add local nodes as ports
>
> //=A0=A0=A0 remote devices appear in the list as well
>
> if (reset.node_id =3D=3D reset.local_node_id) {
>
> =A0=A0=A0=A0=A0=A0=A0 fname_str_sz =3D sizeof(ports[i].device_file) - 1;
>
> =A0=A0=A0=A0=A0=A0=A0 strncpy(ports[i].device_file, filename, fname_str_s=
z);
>
> =A0=A0=A0=A0=A0=A0=A0 ports[i].device_file[fname_str_sz] =3D '\0';
>
> =A0=A0=A0=A0=A0=A0=A0 ports[i].node_count =3D (reset.root_node_id & 0x3f)=
 + 1;
>
> =A0=A0=A0=A0=A0=A0=A0 ports[i].card =3D get_info.card;
>
> =A0=A0=A0=A0=A0=A0=A0 i++;
>
> }
>
>
>
> Thanks
>
>
>
> Michael Thireos
>
> mthireos@vanteon.com
>
> Principal Software Engineer
>
> Vanteon
>
>



--=20
+-DRD-+



